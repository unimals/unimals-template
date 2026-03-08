# Label Strategy

This repository uses a structured label system for triage, planning, and release visibility.

## Principles

- Labels should be predictable and composable
- Prefer prefixes for grouped meaning
- Use labels to support triage, priority, release planning, and documentation workflow
- Avoid overlapping labels with unclear ownership

## Label Groups

### Type
- `type/bug` — Defect, regression, or broken behavior
- `type/feature` — New feature or product capability
- `type/enhancement` — Improvement to an existing capability
- `type/docs` — Documentation-only work
- `type/chore` — Maintenance, cleanup, tooling, or internal work
- `type/question` — Clarification or request for information

### Priority
- `priority/blocker` — Must be resolved before release or critical milestone
- `priority/major` — Important default priority
- `priority/minor` — Nice-to-have or non-urgent work

### Status
- `status/triage` — Needs initial review
- `status/ready` — Ready for implementation
- `status/in-progress` — Actively being worked on
- `status/blocked` — Waiting on dependency or decision
- `status/review` — Awaiting review or validation

### Versioning
- `fixVersion/<version>` — Target release for a fix or feature
- `affectedVersion/<version>` — Version affected by a bug

### Documentation
- `doc-needed` — Documentation updates are required
- `doc-not-needed` — No documentation changes needed
- `doc-included` — Required documentation changes are already included
- `doc-label-missing` — PR is missing a valid documentation state

### Effort / onboarding
- `good first issue` — Suitable for newcomers
- `help wanted` — Good candidate for outside contribution

### Resolution
- `duplicate` — Already tracked elsewhere
- `invalid` — Not actionable or not a bug
- `wontfix` — Intentionally not planned

## Rules

- Every issue should ideally have one `type/*` label and one `priority/*` label
- Every PR should have exactly one documentation state label
- Version labels are optional and only used when release planning matters
- Avoid applying multiple labels from the same mutually exclusive group unless explicitly intended

## Suggested automation

- Add `status/triage` by default to new issues
- Require one documentation state on PRs
- Optionally sync labels from `.github/labels.yml`
