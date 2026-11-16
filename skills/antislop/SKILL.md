---
name: antislop
description: Rewrites wordy phrases in prose, docs, skills, and instructions into shorter forms with the same meaning. Use when the user runs /antislop, asks to tighten or de-slop text, or reviews writing for wordiness.
---

# Antislop

Scan the given text or files. List each wordy phrase with a shorter rewrite. Do not edit files unless the user asks.

## Patterns

Apply every pattern in [PATTERNS.md](PATTERNS.md). Name the pattern term in each finding.

## Word Substitutions

- "using" replaces "leveraging"

## Rules

- Keep every fact, condition, negation, and number. A shorter phrase that changes meaning is wrong.
- Keep code, commands, paths, and quoted errors verbatim.
- Skip a rewrite that saves no words or reads worse.

**Reply:** `file:line` (if any), pattern term, original, rewrite, per finding.
