---
name: antislop
description: Rewrites wordy phrases in prose, docs, skills, and instructions into shorter forms with the same meaning. Use when the user invokes the antislop skill, asks to tighten or de-slop text, or reviews writing for wordiness.
---

# Antislop

Scan the given text or files. List each wordy phrase with a shorter rewrite. Do not edit files unless the user asks.

## Linguistics

Apply every pattern in [LINGUISTICS.md](LINGUISTICS.md). Name the pattern term in each finding.

## Guidelines

Apply every rule in [GUIDELINES.md](GUIDELINES.md). Name the rule in each finding.

## Rules

- Keep every fact, condition, negation, and number. A shorter phrase that changes meaning is wrong.
- Keep code, commands, paths, and quoted errors verbatim.
- Skip a linguistics rewrite that saves no words or reads worse. Guidelines always apply.

**Reply:** `file:line` (if any), pattern term or guideline, original, rewrite, per finding.
