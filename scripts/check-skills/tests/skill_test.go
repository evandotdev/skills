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
		{"codex mention in default prompt", "", "interface: {display_name: 'example', short_description: 'Run $example', default_prompt: 'Use $example to plan.'}", true},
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

func TestDescriptionIsAgentAgnostic(t *testing.T) {
	for _, tc := range []struct {
		name, description string
		valid             bool
	}{
		{"plain words", "Use when the user invokes the example skill.", true},
		{"paths", "Writes evals/<name>/ and ~/.cursor/rules for UI/CLI use.", true},
		{"slash command", "Use when the user runs /example.", false},
		{"dollar mention", "Use $example to plan.", false},
		{"leading slash command", "/example plans a change.", false},
		{"quoted slash command", "Use when the user says '/example'.", false},
	} {
		t.Run(tc.name, func(t *testing.T) {
			body := "---\nname: example\ndescription: \"" + tc.description + "\"\n---\nBody"
			err := validate.Skill("example", []byte(body), nil)
			if (err == nil) != tc.valid {
				t.Fatalf("valid=%t, got %v", tc.valid, err)
			}
		})
	}
}
