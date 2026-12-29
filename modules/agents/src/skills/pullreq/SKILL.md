---
name: pullreq
description: Rules for pull requests and merge requests on any VCS host. Covers size limits, stacks, descriptions, ticket links, and safe changes to an open pull request. Use when opening, splitting, restructuring, retargeting, or updating a pull request or merge request, or when writing its title or description.
---

# Pull Requests

These rules apply to pull requests and merge requests on every host.
The skill of each host gives the commands.
The `git` skill owns the commits and branches inside a pull request.

## Size

- A pull request adds at most 1000 lines.
  Deleted lines, generated files, and lockfiles do not count.
- A generated file is one that a tool writes from a committed source, and
  that a command in the project reproduces.
- Commit a generated file or lockfile with the change to its source, so a
  reviewer reviews the source and can regenerate the output.
- When the work exceeds the limit, split it into a stack.

## Stacks

- Give each pull request in a stack one concept.
- Order the stack so each pull request builds on the one below it.
  A reviewer reads the stack from the root up, as an argument.
- Put a contract before its callers, a scaffold before its features, and
  a refactor before the change that needs it.
- Each child targets its parent.
  Only the root targets the trunk.
- Each pull request passes the project checks on its own head.
- State the position of each pull request in the stack in its
  description.
- Merge a stack from the root up.

## Tickets

- Link each pull request to the ticket it serves, with the linking
  syntax of the tracker.
- Only the pull request that completes the ticket closes it.
  In a stack, that is the top pull request.
  The others reference the ticket as partial work.

## Description

- Use the headers `Context`, `Changes`, and `Tests`.
  Add other headers as appropriate.
- `Context` states the goal of the change and what motivates it.
  - For a feature, name the concrete gap or need it addresses.
  - For a fix, name the concrete failure mechanism: what broke, in what
    scenario, and why.
- `Changes` is a complete changelist.
  Write short bullets, each naming what changed and why it is correct.
- `Tests` holds one line per case: a plain English scenario and its
  outcome.
  Never write a pass count or a checklist.
- When the change is visible in a user interface, show a screenshot of
  each new or changed screen.
- Never add attribution or generator footers.
- Use precise and plain language:
  - Never narrate the process.
  - State a scope boundary as a fact about the code, not as an excuse.
  - Avoid hedging and self-congratulation.
- Format the body with the `platform-markdown` skill.

## Change an open pull request

- Retarget a pull request by changing its base.
  Never close and recreate it, because that destroys its reviews,
  comments, and history.
- Keep the name of the head branch of an open pull request.
  Renaming it closes the pull request.
- To restructure an open pull request, keep it as one layer of the new
  stack, and retarget it.
- After a restructure, prove that the content is unchanged: the tree at
  the top of the new stack equals the tree of the original head.
