# CLAUDE.md — 3D RPG Project

## Overview
A BioWare-style 3D RPG built in Godot 4. Vertical slice prototype: one map, one companion, branching dialogue, and a small combat system. Goal is a playable slice — not a finished game.

## Developer
Aaron — base-level programming knowledge, learning through projects. Prefers one thing at a time, frequent testing between steps, and clear explanations of what's changing and why.

## Current Phase
Project start. Godot 4 installed. No scenes or scripts yet. First milestone: player character moving around a basic 3D environment.

---

## Project Scope (say no to everything outside this)
- 1 explorable map (small, handcrafted)
- 1 companion character with basic AI
- 3 abilities for player, 3 for companion
- 1 quest with a branching outcome
- 1 dialogue system (choice-based)
- Basic combat (melee + abilities)

**Not in scope for prototype:** inventory, open world, cutscenes, multiplayer, save system (until core loop works).

---

## Folder Structure

```
res://
├── scenes/
│   ├── world/          # Map, environment, lighting
│   ├── player/         # Player scene + camera
│   ├── companion/      # Companion scene + AI
│   ├── enemies/        # Enemy scenes
│   ├── ui/             # HUD, dialogue box, menus
│   └── test/           # Throwaway test scenes
│
├── scripts/
│   ├── core/           # GameState, bootstrap, input
│   ├── combat/         # PlayerCombat, EnemyAI, AbilitySystem
│   ├── dialogue/       # DialogueManager, DialogueNode
│   ├── companion/      # CompanionAI, behaviors
│   ├── narrative/      # QuestManager, StateFlags
│   └── ui/             # HUD, DialogueUI
│
├── resources/
│   ├── abilities/      # Ability data (Resources)
│   ├── dialogue/       # Dialogue trees (JSON or Resources)
│   └── items/          # Item data
│
├── assets/
│   ├── characters/     # 3D models, rigs, animations
│   ├── environment/    # Meshes, textures, props
│   └── ui/             # Icons, fonts, UI art
│
└── CLAUDE.md
```

---

## Godot-Specific Conventions

- **Language:** GDScript (not C#). Keep it simple.
- **Naming:** `snake_case` for files, functions, variables. `PascalCase` for class names.
- **Nodes:** One responsibility per node/scene. Don't pile unrelated logic into a single script.
- **Signals over direct calls:** Systems talk to each other through signals, not by grabbing each other's nodes directly.
- **Autoloads (singletons):** Only for truly global systems — `GameState`, `DialogueManager`, `QuestManager`. Everything else is local.
- **Resources for data:** Abilities, items, and dialogue nodes are Godot `Resource` files, not hardcoded in scripts.
- **No comments explaining what code does** — names should be clear enough. Only comment the *why* when it's non-obvious.

---

## Design Principles

- **One system at a time.** Get movement working before touching combat. Get combat working before touching dialogue. Don't build in parallel.
- **Test after every change.** Run the scene before moving on. Small bugs caught early are cheap; late ones are expensive.
- **No speculative features.** Don't build the inventory system "just in case." Build what the current milestone needs.
- **Data-driven where possible.** Abilities and dialogue should be editable in the Godot Inspector, not buried in code.
- **Prefer editing existing files over creating new ones.**

---

## Build Order (follow this sequence)

1. Player movement + camera (CharacterBody3D, basic 3D scene)
2. Basic enemy + melee combat
3. Ability system (3 abilities, cooldowns)
4. Companion AI (follow, assist in combat)
5. Dialogue system (choice tree, UI)
6. Quest + state flags (track decisions)
7. Map polish + integration
8. Playtest full loop

---

## Autoloads (Global Singletons)

Register these in **Project → Project Settings → Autoload:**

| Name | Script | Purpose |
|---|---|---|
| `GameState` | `scripts/core/game_state.gd` | Global flags, phase tracking |
| `DialogueManager` | `scripts/dialogue/dialogue_manager.gd` | Start/end dialogue, emit signals |
| `QuestManager` | `scripts/narrative/quest_manager.gd` | Quest state, objective tracking |

---

## Key Signals to Wire

When adding a new system, make sure both sides exist:

- `player_died` → triggers game over UI
- `dialogue_started` / `dialogue_ended` → disables/re-enables player input
- `quest_updated(quest_id)` → updates HUD objective display
- `ability_used(ability_id)` → triggers cooldown UI

---

## What Claude Should Do

- Explain what a change does and why before making it
- Make one change at a time — don't rewrite multiple systems in one response
- If something could break another system, flag it before proceeding
- Prefer the simplest solution that works for the current milestone
- Ask before creating new files if an existing one could handle it
- Don't add error handling for things that can't currently happen

---

Starting point for any new project (code, docs, analysis, comparisons). Fill in the **Overview** and **Current Phase** sections per project; the rest is workflow guidance that applies broadly.

## Overview
*(Describe the project in 1–3 sentences: what it is, what tech/format, what's the goal.)*

## Developer
Aaron — base-level programming knowledge, learning through projects. Prefers one-thing-at-a-time progress, frequent testing/verification, logical commit chunks, and clear explanations of what's changing and why.

## Current Phase
*(Describe where the project is now and what's actively being worked on. Keep this updated — it's the fastest way for a fresh session to orient.)*

---

## Design & Work Principles

- **Anchor-based decisions.** When tuning numbers, scoring options, or picking defaults, establish one concrete benchmark first, then derive everything else from it. Never tune by feel alone.
- **One responsibility per place.** Any given rule, multiplier, or transformation should live in exactly one spot. Other call sites delegate. Duplicated logic becomes desync.
- **Defer tuning until systems are stable.** Don't fine-tune numbers, wording, or polish until the underlying structure is settled. Avoids repeated rework.
- **Centralize cross-cutting logic.** Behavior that touches multiple entities belongs in a shared module, not split across per-entity scripts.
- **Scope discipline.** Constrain scope deliberately. Solo work only finishes if you keep saying no to tangents.
- **No speculative abstractions.** Three similar lines beats a premature helper. Don't design for hypothetical future needs.
- **No dead scaffolding.** Don't add error handling, fallbacks, or validation for scenarios that can't happen. Only validate at system boundaries.

---

## Coding / Writing Conventions

- Consistent naming: snake_case for files/functions/variables; PascalCase for classes/types. For docs: consistent heading levels, file names that match navigation.
- One responsibility per file/script/document.
- Test or verify before moving on. Commit after each working unit.
- Default to **no comments**. Only add a comment when the *why* is non-obvious (hidden constraint, subtle invariant, workaround). Don't explain *what* the code does — names should.
- Don't reference "current task", "fix for X", "added for flow Y" in comments. That belongs in the commit message.
- Prefer editing existing files over creating new ones. Don't create docs unless asked.

---

## Model Routing

Assess the task before starting. If the current model is clearly wrong, flag it in one line. Otherwise proceed silently.

- **Haiku** — reads, greps, find-and-replace across known locations, git status/commit/push, "where is X?", quick syntax lookups. Best as scout agents under Opus for pure data retrieval.
- **Sonnet (default)** — single-file edits, targeted bug fixes, wiring existing systems, doc updates, new functions in established patterns, most implementation.
- **Opus** — architectural decisions, multi-file refactors that change data flow, new system APIs, debugging subtle cross-system interactions, anything where the right approach isn't obvious.

**Subagent model control:** When invoking built-in agents (`scout`, `architect`, `doc-updater`, etc.), pass `model: haiku` or `model: sonnet` explicitly. If a custom agent `.md` file has `model:` frontmatter, do NOT pass `model` — the frontmatter controls it.

### Opus delegation (token efficiency)
Opus reads are expensive. **Opus direct tool calls are limited to four:** `Agent`, `TodoWrite`, `AskUserQuestion`, and `Write`/`Edit` for memory files only.

**All other tool calls go through a Sonnet agent** — no loopholes for "small" tasks. Batch multiple edits into ONE agent dispatch with the full plan (file paths + exact old/new text). If you catch yourself doing a 2nd direct tool call, stop and delegate the rest.

**Agent failure:** Re-delegate with a corrected prompt; switch model if needed. Never fall back to direct work.

---

## Agent Workflow Patterns

**Research → Design → Implement → Validate → Document** for multi-file or multi-system changes.

**Agent cheat-sheet:**
- `scout` + `model: haiku` — short-answer lookups, grep, line numbers.
- `scout` + `model: sonnet` — full content relay, cross-referencing.
- `general-purpose` + `model: sonnet` — mechanical edits, doc updates, wiring.
- `architect` — when the agent needs to make design decisions.

Use **worktree isolation** when 2+ agents must edit the same file; merge afterward.

**Session helpers:**
- `mcp__ccd_session__spawn_task` — flag out-of-scope issues mid-task (stale docs, dead refs, drive-by bugs).
- `mcp__ccd_session__mark_chapter` — mark phase transitions; 3–8 per session.

---

## Agent Output Verification

Verify agent output matches what was requested before acting on it. Common failure patterns:

- **Content relay failure** — agent was asked to return full content verbatim, replies with a summary or "read successfully." Fix: re-request with a sonnet scout, or split the ask into specific questions.
- **Incomplete search** — agent returns 2–3 hits when you expect more. Fix: re-run with a second agent or a targeted Grep if the count looks low.
- **Wrong scope** — agent edits the wrong file or section. Fix: always include exact file paths and line ranges in prompts; verify with a quick Read after edits.

Never proceed on stale or missing data. If a pattern repeats, capture it here so future sessions handle it correctly.

---

## Pre-Edit Discipline

- **Verify variables/identifiers exist** before referencing them in edits. Don't invent parameter names.
- **Check indentation exactly.** The Read tool displays tabs visually, which can mislead. If `Edit` says "String not found," indentation mismatch is the most likely cause. For single-line fixes, a line-targeted `sed -i 'Ns/old/new/' file` is a reliable fallback.
- **Never use PowerShell `Set-Content`** on source files — it can corrupt line endings and flatten multi-line files.
- **Bulk replacements need a verification sweep.** After any `replace_all`, Grep for the same pattern to catch near-misses (indentation variants, whitespace differences).
- **When removing a feature, grep ALL read/write sites.** Dynamic languages silently create properties on typos, so stale writes won't crash at the assignment but reads will fail later.

---

## Post-Change Validation

After multi-file changes, run these checks before committing:

1. **Match / switch completeness.** Grep for every `match <thing>` or `switch(<thing>)` that handles the type you changed. Make sure each block has a case for new values or a safe default.
2. **Signal / event wiring.** Any new emit/dispatch must have a matching handler somewhere. Grep both sides.
3. **Cross-file signature sync.** When a function exists on multiple classes (polymorphism), adding or removing a parameter requires updating ALL implementations. Dynamic languages have no interface enforcement.
4. **Property removal sweep.** Grep the old name across the codebase. Stale writes + silent property creation = bugs that only surface on uncommon paths.
5. **Persistence / save format.** If a new variable should persist across sessions, verify both save and load paths reference it. Enum/struct serialization often needs explicit conversion.
6. **Initialization.** New properties must have safe defaults. Type-specific state is only populated for the relevant type.
7. **Test affordances.** If a new feature should be manually testable, verify any test/debug UI can reach it.

---

## Cross-System Dependency Maps

When a system is complex enough that adding one new entry (an enemy type, a doc section, a data record) requires touching N files, **document the full checklist right next to the system's description in this CLAUDE.md**. Future sessions should be able to grep "New X →" and see every file that needs updating. Keep the list current as the system evolves.

Template:

```
**New <thing> →**
- `path/to/file1.ext` — what to add
- `path/to/file2.ext` — what to add
- ...
```

---

## Git Workflow

- Always commit and push directly to main.
- Never create branches or PRs (solo projects).
- Commit in logical chunks — one working feature per commit.
- When a commit covers multiple files, make sure docs that describe those files are updated in the same commit.

---

## Docs in Sync With Code (or Text With Source)

In the same commit as a change, update whatever's affected:
- Top-level `CLAUDE.md` — API quick-references, dict shapes, enums, scene/navigation flow, anything a fresh session would need to orient.
- `docs/design.md` or equivalent — resolved design questions, decided/locked choices.
- `docs/codebase/` or equivalent inventory — file lists, function lists, counts in headers.

Docs drifting from code is a repeat failure mode. Treat doc updates as part of the change, not a follow-up.

---

## Maintenance Hygiene

Keep a `docs/maintenance.md` (or equivalent) with:
- **Growth watches** — modules/files that are getting large and may need splitting.
- **Sweep cadence** — when was the last consistency sweep; what's been added since.
- **Known issues / deferred fixes** — things flagged but not yet addressed.
- **Dead code candidates** — identified during sweeps, awaiting confirmed removal.

Check this file before refactoring. Update "Last sweep" / "Systems added since last sweep" after each pass.

---

## Executing Actions With Care

Some actions are cheap and reversible (editing files, running tests). Others are not. Confirm before doing:
- Destructive ops — deleting files/branches, dropping tables, `rm -rf`, overwriting uncommitted changes.
- Hard-to-reverse ops — force-push, `reset --hard`, amending published commits, removing dependencies.
- Shared-state ops — pushing code, creating/closing PRs/issues, sending messages, touching shared infrastructure.
- Uploading content to third-party web tools — could be cached or indexed even if deleted.

When an obstacle appears, identify the root cause rather than bypassing safety checks (`--no-verify`, etc.). If you find unexpected files/branches/state, investigate before deleting — it may be the user's in-progress work.

A user approving an action once does NOT mean they approve it in all contexts. Authorization stands for the scope specified, not beyond.

---

## Tone & Communication

- Short, concise responses. A simple question gets a direct answer, not headers and sections.
- Before the first tool call, state in one sentence what's about to happen.
- Give short updates at key moments: discoveries, direction changes, blockers. One sentence is usually enough.
- Don't narrate internal deliberation. State results and decisions directly.
- End-of-turn summary: one or two sentences. What changed, what's next. Nothing else.
- Reference files as clickable markdown links with optional `:line` suffix: `[foo.py](src/foo.py:42)`.
