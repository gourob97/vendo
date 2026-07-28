---
name: pseudocode-first-impl
description: >-
  Implement Vendo tasks with chat-only architecture-shaped pseudocode first,
  then stop until the user approves. Use when the user asks to implement,
  create, scaffold, add, or fix a feature/task, or mentions pseudocode-first
  / this skill. Skip the gate only for trivial one-file edits.
---

# Pseudocode-First Implementation (Vendo)

## Purpose

Help the user **learn** the codebase: show the shape of a change (layers, files,
data flow) in chat **before** writing Dart. Pseudocode stays in the conversation
— never commit `.pseudo` files or leave design pseudocode under `lib/`.

## When this skill applies

- User asks to implement / create / scaffold / add / fix something non-trivial
- User mentions “pseudocode first” or this skill by name

### Skip the gate (go straight to code)

Trivial edits only, e.g. rename, typo, one-line fix, comment — **one file,
no new layer/type/route**. If unsure, use the gate.

## Hard rule

1. Explore existing patterns (similar feature, `docs/ARCHITECTURE.md`, project rules).
2. Output **Goal → Touch points → Data flow → Pseudocode → Open questions**.
3. **STOP.** Do not write, edit, or scaffold code yet.
4. Wait for explicit go-ahead: “implement”, “go ahead”, “LGTM”, or clear edits
   to the plan (“change X, then implement”).
5. Only then implement, matching the agreed plan and Vendo conventions.
   Keep diffs minimal.

If the user says in the **same** message “pseudocode then implement” / “plan and
build”, still show the pseudocode first in that reply, then implement in a
follow-up step within the same turn only if they were explicit — prefer stopping
when learning is the goal.

Default when ambiguous: **stop after pseudocode**.

## Output template (chat only)

Use this structure every time:

```markdown
### Goal
One sentence: what changes and why.

### Touch points
- `lib/features/<name>/domain/...` — …
- `lib/features/<name>/data/...` — …
- `lib/features/<name>/presentation/...` — …
- `lib/core/...` — … (only if needed)
List real paths when known; mark **new** vs **edit**.

### Data flow
UI event → Bloc/Cubit → (UseCase?) → Repository → Firebase/DTO → Entity → state → UI

### Pseudocode

**Domain**
```
entity / repo interface / optional use case
```

**Data**
```
DTO, mapper, datasource, repo impl
map errors → Failure
```

**Presentation**
```
events / states (loading | loaded | error)
bloc/cubit handlers
page: dumb UI, listen/dispatch only
```

**Routing / DI** (if needed)
```
GoRouter path with IDs; Kiwi registration
```

### Native parallel (short, optional)
One or two lines mapping to UIKit/SwiftUI/Views/Compose — skip if noise.

### Open questions
- Ambiguities to resolve before coding (or “None — ready when you say implement”).
```

## Pseudocode style

- Architecture-shaped, not essays.
- Prefer: `WHEN AddToCart(productId)` → `repo.add` → `emit CartLoaded(items)`.
- Name layers explicitly; don’t invent parallel architectures.
- Align with Vendo: presentation → domain ← data; UI dumb; repo interface in
  domain; DTO→Entity; Failure in repo; Cubit vs Bloc per project rules;
  UseCase only for complex/multi-repo logic.
- Cite existing similar files when useful (path + brief “mirror this”).

## After approval

- Implement exactly the agreed plan; if you must deviate, say so briefly first.
- No drive-by refactors.
- Do not re-dump the full pseudocode unless the plan changed.
- Point at the new/changed files so the user can trace the real code against the plan.

## Related

- Architecture: `docs/ARCHITECTURE.md`, `.cursor/rules/vendo-architecture.mdc`
- Workflow (no code unless asked): `.cursor/rules/vendo-workflow.mdc`
- Native teaching maps: skill `flutter-for-native-devs` when comparing concepts
