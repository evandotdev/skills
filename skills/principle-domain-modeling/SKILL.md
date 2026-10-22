---
name: principle-domain-modeling
description: "Apply before writing logic: choosing core types and data structures for a feature. Model the domain with Domain-Driven Design building blocks so rules live in structure instead of scattered conditionals."
disable-model-invocation: true
---

# Domain Modeling

- **Speak ubiquitous language.** Name types, fields, and functions with the domain's terms. Use `/ubiquitous-language` to record new or changed terms.
- **Name data shape first.** Choose core types before you write any code.
- **Draw bounded context.** A term has one meaning inside one context. If a word means different things in two places, model two types and translate at the edge e.g. Customer in a Sales Context VS Support Context
- **Entity or value object.** Use an entity when identity persists through change (`Order`). Use an immutable value object when only its attributes matter (`Money`, `Address`). Prefer value objects.
- **Guard invariants in aggregates.** Group objects that must stay consistent under one aggregate root. Change them only through the root, which enforces the rules. Reference other aggregates by ID.
- **Make illegal states unrepresentable.** Use a state machine or discriminated union instead of boolean flags. Wrap semantic primitives (`EmailAddress`, not `string`).
- **Put behavior on the model.** Domain operations live on the entity or a domain service, not in controllers or repositories.
- **Keep the domain pure.** Domain types do not import HTTP, database, or framework code. Repositories load and save whole aggregates.
- **Name what happened.** Record significant changes as past-tense domain events (`OrderPlaced`) when other parts of the system react to them.
- **Record hard decisions.** Write an ADR per [ADR-FORMAT.md](ADR-FORMAT.md) when a decision passes its three-part test.
