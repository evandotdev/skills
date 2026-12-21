package validate

import (
	"fmt"
	"regexp"
	"strings"
)

var replacement = regexp.MustCompile(`^superseded by \[([0-9]{4})\]\(([^()]+)\)$`)
var heading = regexp.MustCompile(`(?m)^#+[ \t]+.*$`)

func ADR(id, text string, records map[string]string) error {
	text = strings.ReplaceAll(text, "\r\n", "\n")
	headings := heading.FindAllString(text, -1)
	bodies := heading.Split(text, -1)
	if len(headings) < 2 || bodies[0] != "" || !strings.HasPrefix(text, "# ") || strings.TrimSpace(headings[0][1:]) == "" || strings.TrimSpace(bodies[1]) == "" {
		return fmt.Errorf("expected a decision title and context before ## Status")
	}
	if headings[1] != "## Status" {
		return fmt.Errorf("expected ## Status after the decision")
	}
	status := strings.TrimSpace(bodies[2])
	if status != "accepted" {
		link := replacement.FindStringSubmatch(status)
		if link == nil {
			return fmt.Errorf("expected accepted or superseded by [NNNN](NNNN-slug.md)")
		}
		if link[1] <= id || records[link[1]] != "docs/adr/"+link[2] {
			return fmt.Errorf("supersession link must match a later ADR: %s", status)
		}
	}
	previous := 0
	for i, title := range headings[2:] {
		order := map[string]int{"## Considered Options": 1, "## Consequences": 2}[title]
		if order <= previous {
			return fmt.Errorf("unexpected or out-of-order heading %q; optional sections are Considered Options then Consequences", title)
		}
		if !strings.HasPrefix(strings.TrimSpace(bodies[i+3]), "- ") {
			return fmt.Errorf("%s needs a bullet list or should be omitted", title)
		}
		previous = order
	}
	return nil
}
