// Copyright 2025 The Casdoor Authors. All Rights Reserved.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

package object

import (
	"fmt"

	"github.com/casdoor/casdoor/util"
)

func (syncer *Syncer) getOriginalGroups() ([]*OriginalGroup, error) {
	provider := GetSyncerProvider(syncer)
	return provider.GetOriginalGroups()
}

func (syncer *Syncer) createGroupFromOriginalGroup(originalGroup *OriginalGroup) *Group {
	group := &Group{
		Owner:       syncer.Organization,
		Name:        originalGroup.Name,
		CreatedTime: util.GetCurrentTime(),
		UpdatedTime: util.GetCurrentTime(),
		DisplayName: originalGroup.DisplayName,
		Type:        originalGroup.Type,
		Manager:     originalGroup.Manager,
		IsEnabled:   true,
	}

	// A group whose provider reported a parent is nested under it; otherwise it
	// sits directly under the organization, which is how Casdoor marks a top-level
	// group (see the built-in groups, whose ParentId is the organization name).
	if originalGroup.ParentId != "" {
		group.ParentId = originalGroup.ParentId
		group.IsTopGroup = false
	} else {
		group.ParentId = syncer.Organization
		group.IsTopGroup = true
	}

	if originalGroup.Email != "" {
		group.ContactEmail = originalGroup.Email
	}

	return group
}

func (syncer *Syncer) syncGroups() error {
	fmt.Printf("Running syncGroups()..\n")

	// Get existing groups from Casdoor
	groups, err := GetGroups(syncer.Organization)
	if err != nil {
		line := fmt.Sprintf("[%s] %s\n", util.GetCurrentTime(), err.Error())
		_, err2 := updateSyncerErrorText(syncer, line)
		if err2 != nil {
			panic(err2)
		}
		return err
	}

	// Get groups from the external system
	oGroups, err := syncer.getOriginalGroups()
	if err != nil {
		line := fmt.Sprintf("[%s] %s\n", util.GetCurrentTime(), err.Error())
		_, err2 := updateSyncerErrorText(syncer, line)
		if err2 != nil {
			panic(err2)
		}
		return err
	}

	fmt.Printf("Groups: %d, oGroups: %d\n", len(groups), len(oGroups))

	// Create a map of existing groups by name
	myGroups := map[string]*Group{}
	for _, group := range groups {
		myGroups[group.Name] = group
	}

	// Sync groups from external system to Casdoor
	newGroups := []*Group{}
	for _, oGroup := range oGroups {
		if _, ok := myGroups[oGroup.Name]; !ok {
			newGroup := syncer.createGroupFromOriginalGroup(oGroup)
			fmt.Printf("New group: %v\n", newGroup)
			newGroups = append(newGroups, newGroup)
		} else {
			// Group already exists, could update it here if needed
			existingGroup := myGroups[oGroup.Name]

			// Resolve where the provider says this group belongs now, so a
			// department that was renamed or moved in the external system is
			// reflected instead of drifting.
			wantParentId := oGroup.ParentId
			wantIsTopGroup := false
			if wantParentId == "" {
				wantParentId = syncer.Organization
				wantIsTopGroup = true
			}

			if existingGroup.DisplayName != oGroup.DisplayName ||
				existingGroup.ParentId != wantParentId ||
				existingGroup.IsTopGroup != wantIsTopGroup {
				existingGroup.DisplayName = oGroup.DisplayName
				existingGroup.ParentId = wantParentId
				existingGroup.IsTopGroup = wantIsTopGroup
				existingGroup.UpdatedTime = util.GetCurrentTime()
				_, err = UpdateGroup(existingGroup.GetId(), existingGroup, true, "")
				if err != nil {
					fmt.Printf("Failed to update group %s: %v\n", existingGroup.Name, err)
				} else {
					fmt.Printf("Updated group: %s\n", existingGroup.Name)
				}
			}
		}
	}

	if len(newGroups) != 0 {
		_, err = AddGroupsInBatch(newGroups)
		if err != nil {
			return err
		}
	}

	return nil
}

func (syncer *Syncer) syncGroupsNoError() {
	err := syncer.syncGroups()
	if err != nil {
		fmt.Printf("syncGroupsNoError() error: %s\n", err.Error())
	}
}

// syncUserGroupsFromOriginal aligns a user's provider-managed group membership.
//
// It runs independently of the user hash: a person moving between departments does
// not change any of the hashed columns, so relying on the hash would silently miss
// every transfer.
//
// Only groups of the provider-managed type are replaced. Groups maintained by hand
// in Casdoor (permission groups such as admin_groups, or a catch-all staff group)
// use a different type and are preserved, so a sync round never revokes an operator's
// deliberate grant.
func (syncer *Syncer) syncUserGroupsFromOriginal(user *User, oUser *User, managedGroupNames map[string]bool) (bool, error) {
	if len(oUser.Groups) == 0 {
		// The provider reported no membership for this user. Leaving the current
		// groups untouched avoids wiping people out on a partial API response.
		return false, nil
	}

	newGroups := []string{}
	seen := map[string]bool{}

	for _, groupId := range user.Groups {
		_, groupName := util.GetOwnerAndNameFromIdNoCheck(groupId)
		if managedGroupNames[groupName] {
			continue // provider-managed, will be re-added from the provider below
		}
		if !seen[groupId] {
			seen[groupId] = true
			newGroups = append(newGroups, groupId)
		}
	}

	for _, groupId := range oUser.Groups {
		_, groupName := util.GetOwnerAndNameFromIdNoCheck(groupId)
		if !managedGroupNames[groupName] {
			continue // department not synced into Casdoor, skip to avoid a dangling ref
		}
		if !seen[groupId] {
			seen[groupId] = true
			newGroups = append(newGroups, groupId)
		}
	}

	if isSameGroupSet(user.Groups, newGroups) {
		return false, nil
	}

	user.Groups = newGroups
	_, err := updateUser(user.GetId(), user, []string{"groups"})
	if err != nil {
		return false, err
	}

	_, err = userEnforcer.UpdateGroupsForUser(user.GetId(), user.Groups)
	if err != nil {
		return false, err
	}

	return true, nil
}

// isSameGroupSet compares group membership as a set. The provider returns
// department IDs in no guaranteed order, so an ordered comparison would report a
// change on every round and rewrite the row each time.
func isSameGroupSet(a []string, b []string) bool {
	if len(a) != len(b) {
		return false
	}

	seen := map[string]int{}
	for _, item := range a {
		seen[item]++
	}
	for _, item := range b {
		seen[item]--
		if seen[item] < 0 {
			return false
		}
	}

	return true
}

// getProviderManagedGroupNames returns the names of groups that the syncer owns,
// i.e. those mirrored from the external system's own structure. Group membership
// for these is authoritative on the provider side; anything else was created in
// Casdoor and must survive a sync.
func (syncer *Syncer) getProviderManagedGroupNames() (map[string]bool, error) {
	groups, err := GetGroups(syncer.Organization)
	if err != nil {
		return nil, err
	}

	managed := map[string]bool{}
	for _, group := range groups {
		if group.Type == "Physical" {
			managed[group.Name] = true
		}
	}

	return managed, nil
}
