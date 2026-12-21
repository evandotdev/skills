package main

import (
	"fmt"
	"os"
	"regexp"
	"strings"

	"github.com/evandotdev/skills/scripts/check-skills/internal/validate"
)

var adrPath = regexp.MustCompile(`^docs/adr/([0-9]{4})-[a-z0-9]+(-[a-z0-9]+)*\.md$`)

func checkADRs() int {
	paths := strings.Split(string(git("ls-files", "-z", "--", "docs/adr")), "\x00")
	records := map[string]string{}
	status := 0
	for i, path := range paths {
		if path == "" {
			continue
		}
		match := adrPath.FindStringSubmatch(path)
		if match == nil || match[1] != fmt.Sprintf("%04d", i+1) {
			fmt.Fprintf(os.Stderr, "check-skills: %s: expected docs/adr/%04d-slug.md\n", path, i+1)
			status = 1
			continue
		}
		records[match[1]] = path
	}
	for id, path := range records {
		if err := validate.ADR(id, string(git("show", ":"+path)), records); err != nil {
			fmt.Fprintf(os.Stderr, "check-skills: %s: %v\n", path, err)
			status = 1
		}
	}
	return status
}
