package main

import (
	"fmt"
	"os"
	"os/exec"
	"strings"

	"github.com/evandotdev/skills/scripts/check-skills/internal/validate"
)

func git(args ...string) []byte {
	cmd := exec.Command("git", args...)
	cmd.Dir = "../.."
	cmd.Stderr = os.Stderr
	out, err := cmd.Output()
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
	return out
}

func main() {
	paths := strings.Split(string(git("ls-files", "-z", "--", ":(glob)skills/*/SKILL.md", ":(glob)skills/*/agents/openai.y*ml")), "\x00")
	tracked := make(map[string]bool)
	for _, path := range paths {
		tracked[path] = true
	}
	status := checkADRs()
	for _, path := range paths {
		if path == "" {
			continue
		}
		name := strings.Split(path, "/")[1]
		dir := "skills/" + name + "/"
		config := dir + "agents/openai.yaml"
		if path != dir+"SKILL.md" {
			if path != config || !tracked[dir+"SKILL.md"] {
				fmt.Fprintf(os.Stderr, "check-skills: %s: expected agents/openai.yaml alongside a skill with SKILL.md\n", path)
				status = 1
			}
			continue
		}
		var data []byte
		if tracked[config] {
			data = git("show", ":"+config)
		}
		if err := validate.Skill(name, git("show", ":"+path), data); err != nil {
			fmt.Fprintf(os.Stderr, "check-skills: %s%v\n", dir, err)
			status = 1
		}
	}
	os.Exit(status)
}
