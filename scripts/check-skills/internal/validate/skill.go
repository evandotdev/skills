package validate

import (
	"bytes"
	"fmt"
	"go.yaml.in/yaml/v4"
)

func parse(data []byte) (map[string]any, error) {
	var fields map[string]any
	if err := yaml.Load(data, &fields); err != nil {
		return nil, err
	}
	return fields, nil
}

func Skill(name string, body, config []byte) error {
	body = bytes.ReplaceAll(body, []byte("\r\n"), []byte("\n"))
	front, _, closed := bytes.Cut(append(body, '\n'), []byte("\n---\n"))
	if !closed || !bytes.HasPrefix(front, []byte("---\n")) {
		return fmt.Errorf("SKILL.md: missing frontmatter delimiters")
	}
	skill, err := parse(front)
	if err != nil {
		return fmt.Errorf("SKILL.md: %w", err)
	}
	if skill["name"] != name {
		return fmt.Errorf("SKILL.md: name must equal %q", name)
	}
	flag, explicit := skill["disable-model-invocation"]
	disabled, boolean := flag.(bool)
	if explicit && !boolean {
		return fmt.Errorf("SKILL.md: disable-model-invocation must be boolean")
	}
	if config == nil {
		if explicit {
			return fmt.Errorf("agents/openai.yaml required when disable-model-invocation is present")
		}
		return nil
	}
	meta, err := parse(config)
	if err != nil {
		return fmt.Errorf("agents/openai.yaml: %w", err)
	}
	ui, _ := meta["interface"].(map[string]any)
	if ui["display_name"] != name {
		return fmt.Errorf("agents/openai.yaml: interface.display_name must equal %q", name)
	}
	raw, present := meta["policy"]
	policy, valid := raw.(map[string]any)
	if present && !valid {
		return fmt.Errorf("agents/openai.yaml: policy must be a mapping")
	}
	allowed, set := policy["allow_implicit_invocation"]
	if (explicit || set) && allowed != !disabled {
		return fmt.Errorf("agents/openai.yaml: policy.allow_implicit_invocation must be %t", !disabled)
	}
	return nil
}
