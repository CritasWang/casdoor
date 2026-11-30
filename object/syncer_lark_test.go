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

import "testing"

func TestLarkUserToOriginalUserDefaultEmail(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{}}

	user := provider.larkUserToOriginalUser(&LarkUser{
		UserId:          "u-1",
		Name:            "Alice",
		Email:           "alice@example.com",
		EnterpriseEmail: "alice@corp.example.com",
	})

	if user.Email != "alice@example.com" {
		t.Fatalf("default mapping must use email, got %q", user.Email)
	}
}

func TestLarkUserToOriginalUserEnterpriseEmail(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{
		TableColumns: []*TableColumn{
			{Name: "enterprise_email", CasdoorName: "Email"},
		},
	}}

	user := provider.larkUserToOriginalUser(&LarkUser{
		UserId:          "u-1",
		Name:            "Alice",
		Email:           "alice@example.com",
		EnterpriseEmail: "alice@corp.example.com",
	})

	if user.Email != "alice@corp.example.com" {
		t.Fatalf("enterprise_email mapping must override email, got %q", user.Email)
	}
	// Fields not listed in TableColumns keep their default mapping.
	if user.Name != "u-1" || user.DisplayName != "Alice" {
		t.Fatalf("default fields must be preserved, got name=%q displayName=%q", user.Name, user.DisplayName)
	}
}

func TestLarkUserToOriginalUserUnknownColumnIsIgnored(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{
		TableColumns: []*TableColumn{
			{Name: "enterprise_mail", CasdoorName: "Email"}, // typo on purpose
		},
	}}

	user := provider.larkUserToOriginalUser(&LarkUser{
		UserId:          "u-1",
		Name:            "Alice",
		Email:           "alice@example.com",
		EnterpriseEmail: "alice@corp.example.com",
	})

	if user.Email != "alice@example.com" {
		t.Fatalf("unknown column must not overwrite the field, got %q", user.Email)
	}
}

func TestLarkUserFieldValue(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{}}
	u := &LarkUser{UserId: "u-1", EnterpriseEmail: "alice@corp.example.com"}

	if v, ok := provider.getLarkUserFieldValue(u, "enterprise_email"); !ok || v != "alice@corp.example.com" {
		t.Fatalf("enterprise_email = %q, %v", v, ok)
	}
	if _, ok := provider.getLarkUserFieldValue(u, "enterprise_mail"); ok {
		t.Fatal("unknown field must return ok=false")
	}
}

func TestGetLarkUserIdPrefersOpenId(t *testing.T) {
	// user_id is empty on most tenants, so open_id must decide the key
	if got := getLarkUserId(&LarkUser{OpenId: "ou_1", UnionId: "on_1", UserId: "u-1"}); got != "ou_1" {
		t.Fatalf("open_id must be preferred, got %q", got)
	}
	if got := getLarkUserId(&LarkUser{UnionId: "on_1", UserId: "u-1"}); got != "on_1" {
		t.Fatalf("union_id must be the first fallback, got %q", got)
	}
	if got := getLarkUserId(&LarkUser{UserId: "u-1"}); got != "u-1" {
		t.Fatalf("user_id must be the last fallback, got %q", got)
	}
	if got := getLarkUserId(&LarkUser{Name: "alice"}); got != "" {
		t.Fatalf("a user without any identifier must yield an empty key, got %q", got)
	}
}

func TestLarkUserToOriginalUserUsesOpenIdAndDepartments(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{Organization: "lark"}}

	user := provider.larkUserToOriginalUser(&LarkUser{
		OpenId:        "ou_1",
		Name:          "Alice",
		DepartmentIds: []string{"od_1", "0", ""},
	})

	if user.Id != "ou_1" || user.Name != "ou_1" {
		t.Fatalf("identity must come from open_id, got id=%q name=%q", user.Id, user.Name)
	}
	if user.Lark != "ou_1" {
		t.Fatalf("the Lark account must be linked by open_id, got %q", user.Lark)
	}
	if len(user.Groups) != 1 || user.Groups[0] != "lark/od_1" {
		t.Fatalf("one department must become one group ID, got %v", user.Groups)
	}
}

func TestLarkUserToOriginalUserEmptyMappingKeepsIdentity(t *testing.T) {
	// a tenant without the user_id permission reports an empty user_id
	provider := &LarkSyncerProvider{Syncer: &Syncer{
		Organization: "lark",
		TableColumns: []*TableColumn{
			{Name: "user_id", CasdoorName: "Name"},
			{Name: "user_id", CasdoorName: "Id"},
		},
	}}

	user := provider.larkUserToOriginalUser(&LarkUser{OpenId: "ou_1", Name: "Alice"})

	if user.Id != "ou_1" || user.Name != "ou_1" {
		t.Fatalf("an empty mapping must not wipe the identity, got id=%q name=%q", user.Id, user.Name)
	}
}

func TestLarkDepartmentToOriginalGroup(t *testing.T) {
	provider := &LarkSyncerProvider{Syncer: &Syncer{Organization: "lark"}}

	top := provider.larkDepartmentToOriginalGroup(&LarkDept{OpenDepartmentId: "od_1", ParentDepartmentId: "0", Name: "Engineering"}, false)
	if top.Name != "od_1" || top.Id != "lark/od_1" || top.DisplayName != "Engineering" {
		t.Fatalf("unexpected top group: %+v", top)
	}
	if top.ParentId != "" {
		t.Fatalf("a top department must not have a parent, got %q", top.ParentId)
	}
	if top.Type != "department" {
		t.Fatalf("departments must be typed like the other department syncers, got %q", top.Type)
	}

	child := provider.larkDepartmentToOriginalGroup(&LarkDept{OpenDepartmentId: "od_2", ParentDepartmentId: "od_1"}, true)
	if child.ParentId != "od_1" {
		t.Fatalf("a nested department must point at its parent group name, got %q", child.ParentId)
	}
	if child.DisplayName != "od_2" {
		t.Fatalf("a nameless department must fall back to its ID, got %q", child.DisplayName)
	}
}

func TestMergeLarkDepartmentIds(t *testing.T) {
	got := mergeLarkDepartmentIds([]string{"od_1"}, []string{"od_1", "od_2", ""})
	if len(got) != 2 || got[1] != "od_2" {
		t.Fatalf("departments must be merged without duplicates or empties, got %v", got)
	}
}
