package tests

import (
	"testing"

	"github.com/evandotdev/skills/scripts/check-skills/internal/validate"
)

func TestInvocation(t *testing.T) {
	const ui = "interface: {display_name: 'example'}\n"
	const allow = ui + "policy: {allow_implicit_invocation: true}"
	const deny = ui + "policy: {allow_implicit_invocation: false}"
	for _, tc := range []struct {
		name, flag, config string
		valid              bool
	}{
		{"defaults", "", "", true},
		{"display only", "", ui, true},
		{"explicit only", "true", deny, true},
		{"implicit", "false", allow, true},
		{"missing config", "false", "", false},
		{"missing policy", "true", ui, false},
		{"missing explicit true", "false", ui, false},
		{"inverted", "true", allow, false},
		{"stale policy", "", deny, false},
		{"quoted flag", "'true'", deny, false},
		{"quoted policy", "true", ui + "policy: {allow_implicit_invocation: 'false'}", false},
		{"wrong case", "", "interface: {display_name: Example}", false},
		{"duplicate key", "", ui + ui, false},
		{"malformed", "", ui + "dependencies: [", false},
		{"second document", "", ui + "---\nother: value", false},
	} {
		t.Run(tc.name, func(t *testing.T) {
			body := "---\nname: example\n"
			if tc.flag != "" {
				body += "disable-model-invocation: " + tc.flag + "\n"
			}
			var config []byte
			if tc.config != "" {
				config = []byte(tc.config)
			}
			err := validate.Skill("example", []byte(body+"---\nBody"), config)
			if (err == nil) != tc.valid {
				t.Fatalf("valid=%t, got %v", tc.valid, err)
			}
		})
	}
}
