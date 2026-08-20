# ISETBio Wiki Instructions

This repository contains the user-facing ISETBio wiki. It does not contain the
MATLAB source code.

## Source of truth for code facts

When documenting current APIs, tutorials, examples, data loading, or tests,
consult the sibling ISETBio repository when it is available:

- `../isetbio/.github/copilot-instructions.md` — repository-wide code guidance
- `../isetbio/.github/skills/<topic>/SKILL.md` — task-specific code workflows
- `../isetbio/tutorials/`, `../isetbio/examples/`, and `../isetbio/validate/`
  — runnable names and current entry points

Do not duplicate MATLAB runtime, testing, or implementation procedures here.
If the sibling repository is unavailable, do not infer current API behavior;
flag the fact for verification or use an authoritative source on ISETBio's
`main` branch.

## Editorial scope

- Keep the Home page and sidebar task-oriented, concise, and current.
- Use the current ISETBio source tree as the authority for supported public
  workflows. Link source files to the `main` branch, never `master` or retired
  `isettools/` paths.
- Clearly distinguish supported user workflows from advanced or experimental
  workflows and historical or retired material.
- Keep durable user guidance in this wiki. Put developer implementation detail
  in ISETBio's `docs/` directory or in its task-specific skills.
- Preserve useful scientific history through a clearly marked archival or
  redirect page rather than silently removing context.

## Consistency checks

Before publishing a substantive update, check the affected internal links,
GitHub source links, image paths, and names of cited tutorials, examples, and
test runners. Update related navigation and screenshots when a page is
substantially reorganized.

Do not claim that an RGC type, test, tutorial, data collection, or other
workflow is supported unless the current ISETBio source confirms it.
