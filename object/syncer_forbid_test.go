// Copyright 2026 The Casdoor Authors. All Rights Reserved.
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
	"testing"

	"github.com/casdoor/casdoor/util"
)

func TestDropForbiddenLift(t *testing.T) {
	columns := []string{"display_name", "hash", "pre_hash", "is_forbidden"}

	tests := []struct {
		description string
		oldUser     *User
		user        *User
		wantColumn  bool
	}{
		{
			"the directory reports an admin-forbidden user as active again",
			&User{Owner: "org", Name: "user", IsForbidden: true},
			&User{Owner: "org", Name: "user", IsForbidden: false},
			false,
		},
		{
			"the directory forbids a user who is active here",
			&User{Owner: "org", Name: "user", IsForbidden: false},
			&User{Owner: "org", Name: "user", IsForbidden: true},
			true,
		},
		{
			"the directory reports a user who is forbidden on both sides",
			&User{Owner: "org", Name: "user", IsForbidden: true},
			&User{Owner: "org", Name: "user", IsForbidden: true},
			true,
		},
	}

	for _, test := range tests {
		got := dropForbiddenLift(columns, test.oldUser, test.user)
		if util.InSlice(got, "is_forbidden") != test.wantColumn {
			t.Errorf("%s: got the columns %v, want is_forbidden in them: %v", test.description, got, test.wantColumn)
		}
		for _, column := range []string{"display_name", "hash", "pre_hash"} {
			if !util.InSlice(got, column) {
				t.Errorf("%s: the column %s was dropped from %v", test.description, column, got)
			}
		}
	}
}

func TestUpdateUserForOriginalFieldsKeepsAdminForbid(t *testing.T) {
	var err error
	// a shared-cache memory database named after the test, so every pooled connection sees the same
	// tables: the webhook a round triggers writes a record from its own goroutine
	ormer, err = NewAdapter("sqlite", "file:"+t.Name()+"?mode=memory&cache=shared", "")
	if err != nil {
		t.Fatalf("failed to open the in-memory database: %v", err)
	}
	defer ormer.close()

	err = ormer.Engine.Sync2(new(User), new(Token), new(Session), new(Record))
	if err != nil {
		t.Fatalf("failed to create the tables: %v", err)
	}

	syncer := &Syncer{
		Owner: "admin",
		Name:  "lark",
		Type:  "Lark",
		TableColumns: []*TableColumn{
			{Name: "display_name", CasdoorName: "DisplayName", IsHashed: true},
		},
	}

	// the admin forbid a user the directory still reports as active: the forbid must survive the round
	_, err = ormer.Engine.Insert(&User{Owner: "org", Name: "kept-forbid", DisplayName: "before", IsForbidden: true})
	if err != nil {
		t.Fatalf("failed to insert the user: %v", err)
	}

	upstream := &User{Owner: "org", Name: "kept-forbid", DisplayName: "after", IsForbidden: false, Hash: "hash", PreHash: "hash"}
	affected, err := syncer.updateUserForOriginalFields(upstream, "name")
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if !affected {
		t.Fatal("the round must still update the columns it is meant to update")
	}

	user, err := getUser("org", "kept-forbid")
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if user == nil {
		t.Fatal("the user disappeared")
	}
	if !user.IsForbidden {
		t.Error("the directory sync lifted the forbid an admin set")
	}
	if user.DisplayName != "after" {
		t.Errorf("got the display name %q, want %q", user.DisplayName, "after")
	}

	// the directory forbids a user who is active here: the forbid is written as before
	_, err = ormer.Engine.Insert(&User{Owner: "org", Name: "new-forbid", IsForbidden: false})
	if err != nil {
		t.Fatalf("failed to insert the user: %v", err)
	}

	upstream = &User{Owner: "org", Name: "new-forbid", IsForbidden: true, Hash: "hash", PreHash: "hash"}
	_, err = syncer.updateUserForOriginalFields(upstream, "name")
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}

	user, err = getUser("org", "new-forbid")
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if user == nil || !user.IsForbidden {
		t.Error("the forbid the directory reports was not written")
	}
}
