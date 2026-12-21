package tests

import (
	"testing"

	"github.com/evandotdev/skills/scripts/check-skills/internal/validate"
)

func TestADR(t *testing.T) {
	const intro = "# Decision\n\nContext.\n\n## Status\n\n"
	const accepted = intro + "accepted"
	const options = "\n\n## Considered Options\n\n- Alternative."
	const effects = "\n\n## Consequences\n\n- Effect."
	records := map[string]string{"0001": "docs/adr/0001-first.md", "0002": "docs/adr/0002-next.md"}
	for _, tc := range []struct {
		name, text string
		valid      bool
	}{
		{"minimal", accepted, true},
		{"full", accepted + options + effects, true},
		{"consequences only", accepted + effects, true},
		{"superseded", intro + "superseded by [0002](0002-next.md)", true},
		{"self link", intro + "superseded by [0001](0001-first.md)", false},
		{"wrong target", intro + "superseded by [0002](0002-other.md)", false},
		{"missing record", intro + "superseded by [0003](0003-other.md)", false},
		{"extra status text", accepted + "; supersedes 0001", false},
		{"proposed", intro + "proposed", false},
		{"no status", "# Decision\n\nContext.", false},
		{"no context", "# Decision\n## Status\naccepted", false},
		{"old heading", accepted + "\n## Why\nReason", false},
		{"order", accepted + effects + options, false},
		{"duplicate", accepted + options + options, false},
		{"empty", accepted + "\n## Consequences\n", false},
	} {
		t.Run(tc.name, func(t *testing.T) {
			if err := validate.ADR("0001", tc.text, records); (err == nil) != tc.valid {
				t.Fatalf("valid=%t, got %v", tc.valid, err)
			}
		})
	}
}
