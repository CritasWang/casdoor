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

func TestIsUserOfApplicationForAutoSignin(t *testing.T) {
	var err error
	ormer, err = NewAdapter("sqlite", "file:"+t.Name()+"?mode=memory&cache=shared", "")
	if err != nil {
		t.Fatalf("failed to open the in-memory database: %v", err)
	}
	defer ormer.close()

	err = ormer.Engine.Sync2(new(Organization))
	if err != nil {
		t.Fatalf("failed to create the organization table: %v", err)
	}

	organizations := []*Organization{
		{Owner: "admin", Name: "built-in", DefaultApplication: "app-built-in"},
		{Owner: "admin", Name: "plm", DefaultApplication: "app-plm"},
	}
	for _, organization := range organizations {
		if _, err = ormer.Engine.Insert(organization); err != nil {
			t.Fatalf("failed to insert the organization %s: %v", organization.Name, err)
		}
	}

	tests := []struct {
		description string
		user        *User
		application *Application
		want        bool
	}{
		{
			"a user of the organization the application belongs to",
			&User{Owner: "plm"},
			&Application{Name: "app-plm", Organization: "plm"},
			true,
		},
		{
			"a user of the organization the shared application is signed in for",
			&User{Owner: "plm"},
			&Application{Name: "app-sales", Organization: "plm", IsShared: true},
			true,
		},
		{
			"a user of an organization that only reaches the shared application through its client id",
			&User{Owner: "built-in"},
			&Application{Name: "app-plm", Organization: "plm", IsShared: true},
			false,
		},
		{
			"the global admin its session is left over from, on an application of another organization",
			&User{Owner: "built-in"},
			&Application{Name: "app-plm", Organization: "plm"},
			false,
		},
		{
			"a user of another organization on an application of an organization that is not shared",
			&User{Owner: "plm"},
			&Application{Name: "app-sales", Organization: "built-in"},
			false,
		},
		{
			"a user of an organization that does not exist",
			&User{Owner: "deleted-organization"},
			&Application{Name: "app-plm", Organization: "plm", IsShared: true},
			false,
		},
	}

	for _, test := range tests {
		got, err := IsUserOfApplicationForAutoSignin(test.user, test.application)
		if err != nil {
			t.Errorf("%s: unexpected error: %v", test.description, err)
			continue
		}
		if got != test.want {
			t.Errorf("%s: got %v, want %v", test.description, got, test.want)
		}
	}
}
func TestGetOrganizationsByDefaultApplication(t *testing.T) {
	var err error
	ormer, err = NewAdapter("sqlite", "file:"+t.Name()+"?mode=memory&cache=shared", "")
	if err != nil {
		t.Fatalf("failed to open the in-memory database: %v", err)
	}
	defer ormer.close()

	err = ormer.Engine.Sync2(new(Organization))
	if err != nil {
		t.Fatalf("failed to create the organization table: %v", err)
	}

	organizations := []*Organization{
		{Owner: "admin", Name: "built-in", DefaultApplication: "app-built-in"},
		{Owner: "admin", Name: "plm", DefaultApplication: "app-shared"},
		{Owner: "admin", Name: "sales", DefaultApplication: "app-shared"},
		{Owner: "admin", Name: "hr", DefaultApplication: "app-hr"},
	}
	for _, organization := range organizations {
		if _, err = ormer.Engine.Insert(organization); err != nil {
			t.Fatalf("failed to insert the organization %s: %v", organization.Name, err)
		}
	}

	found, err := GetOrganizationsByDefaultApplication("app-shared")
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}

	names := []string{}
	for _, organization := range found {
		names = append(names, organization.Name)
	}
	if len(names) != 2 || !util.InSlice(names, "plm") || !util.InSlice(names, "sales") {
		t.Fatalf("got the organizations %v, want [plm sales]", names)
	}
}
