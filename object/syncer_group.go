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
	"github.com/xorm-io/core"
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
		ParentId:    originalGroup.ParentId,
		IsTopGroup:  originalGroup.ParentId == "",
	}

	if group.IsTopGroup {
		group.ParentId = syncer.Organization
	}

	if originalGroup.Email != "" {
		group.ContactEmail = originalGroup.Email
	}

	return group
}

// syncGroups mirrors the groups of the external system into Casdoor and returns the
// names of the groups it mirrored. Those names are the groups this provider owns, and
// syncUsers() reconciles membership against exactly that list.
func (syncer *Syncer) syncGroups() ([]string, error) {
	fmt.Printf("Running syncGroups()..\n")

	// Get existing groups from Casdoor
	groups, err := GetGroups(syncer.Organization)
	if err != nil {
		return nil, err
	}

	// Get groups from the external system
	oGroups, err := syncer.getOriginalGroups()
	if err != nil {
		return nil, err
	}

	fmt.Printf("Groups: %d, oGroups: %d\n", len(groups), len(oGroups))

	providerGroupNames := []string{}
	for _, oGroup := range oGroups {
		if oGroup.Name != "" {
			providerGroupNames = append(providerGroupNames, oGroup.Name)
		}
	}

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
			newGroup := syncer.createGroupFromOriginalGroup(oGroup)

			// Update group display name and other fields if they've changed
			if existingGroup.DisplayName != newGroup.DisplayName || existingGroup.ParentId != newGroup.ParentId {
				existingGroup.DisplayName = newGroup.DisplayName
				existingGroup.ParentId = newGroup.ParentId
				existingGroup.IsTopGroup = newGroup.IsTopGroup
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
			return nil, err
		}
	}

	return providerGroupNames, nil
}

// syncUserGroupsFromOriginal aligns the group membership of a user with the groups the
// provider reported for it.
//
// It runs independently of the user hash: a person moving between departments changes
// none of the hashed columns, so relying on the hash would never notice a transfer.
//
// Only the groups the provider mirrored in this round are replaced. Groups maintained
// by hand in Casdoor (permission groups such as admin_groups, or a catch-all staff
// group) are not among them and therefore survive a sync round, so the sync never
// revokes a deliberate grant.
func (syncer *Syncer) syncUserGroupsFromOriginal(user *User, oUser *OriginalUser, managedGroupNames map[string]bool) (bool, error) {
	if len(oUser.Groups) == 0 {
		// The provider reported no membership for this user. Leaving the current groups
		// untouched keeps a partial API response from wiping the user out.
		return false, nil
	}

	newGroups := []string{}
	seen := map[string]bool{}

	for _, groupId := range user.Groups {
		_, groupName := util.GetOwnerAndNameFromIdNoCheck(groupId)
		if managedGroupNames[groupName] {
			continue // provider-managed, re-added from the provider below
		}
		if !seen[groupId] {
			seen[groupId] = true
			newGroups = append(newGroups, groupId)
		}
	}

	for _, groupId := range oUser.Groups {
		_, groupName := util.GetOwnerAndNameFromIdNoCheck(groupId)
		if !managedGroupNames[groupName] {
			continue // not a group of this provider, skip to avoid a dangling reference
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
	user.UpdatedTime = util.GetCurrentTime()
	// The columns are written directly on purpose: UpdateUser() recomputes the hash from
	// the database syncer of the organization, which is not this syncer, and would reset
	// the hash the incremental sync relies on, leaving every user updated on every round.
	_, err := ormer.Engine.ID(core.PK{user.Owner, user.Name}).Cols("groups", "updated_time").Update(user)
	if err != nil {
		return false, err
	}

	_, err = userEnforcer.UpdateGroupsForUser(user.GetId(), user.Groups)
	if err != nil {
		return false, err
	}

	return true, nil
}

// isSameGroupSet compares two memberships as sets. A provider returns group IDs in no
// guaranteed order, so an ordered comparison would report a change on every round and
// rewrite the row each time.
func isSameGroupSet(a []string, b []string) bool {
	if len(a) != len(b) {
		return false
	}

	seen := map[string]int{}
	for _, groupId := range a {
		seen[groupId]++
	}
	for _, groupId := range b {
		seen[groupId]--
		if seen[groupId] < 0 {
			return false
		}
	}

	return true
}
