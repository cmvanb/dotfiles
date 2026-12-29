---
name: git
description: Apply git conventions for commits and version control.
---

# Git Skill

## When to Commit

- When the user invokes this skill, commit all work without further
  instruction.
  Commit each completed change as soon as it is done.
- When the user also invokes the `worktree` skill, commit inside the
  worktree.
- Otherwise, commit only with the user's explicit permission.
- Never ask to commit.
- Once the user instructs a commit, the permission holds for the rest of
  the session: commit each further completed change without instruction.

## When to Push

- Never push without the user's explicit permission.
- Never ask to push.

## Atomic Commits

- Each commit must represent exactly one logical change.
- Never bundle unrelated changes into one commit.
- Split a refactor from the feature or fix that motivated it.
- A commit adds at most 300 lines, ideally under 200 lines across one or
  two files.
  Generated files and lockfiles do not count.
- Order commits so each builds on the concept of the one before it.
  A reviewer follows the history as the process that built the change.

## Integrating Upstream

- Always rebase onto the target branch.
- Never create merge commits.
- After rebase, push with `--force-with-lease`.

## Commit Messages

- Single line only.
- Keep commit messages terse, preferably **< 50** chars, always **< 80** chars.
- Use a lowercase prefix followed by a colon and space: `feat:`, `fix:`, `build:`, `chore:`, `ci:`, `docs:`, `style:`, `refactor:`, `perf:`, `test:`.
- Capitalize the first letter after the colon.
- End the subject with a period.
- Do not sign commits.
- Do not attribute commits.

## Branch Names

- Use lowercase kebab-case, three to five words.
- Default to `<type>/<name>`, with the same prefixes as commit messages.
