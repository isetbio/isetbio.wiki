---
name: github-wiki
description: Create, reorganize, audit, or update ISETBio GitHub Wiki pages, including Home and sidebar navigation, internal links, source-code references, images, and archival redirects. Do not use for MATLAB source changes or general docs/ work.
metadata:
  version: 1.0.0
  author: Wiki-Agent
---

# ISETBio GitHub Wiki

Maintain the user-facing ISETBio GitHub Wiki. Favor accurate, concise,
task-oriented guidance over comprehensive restatements of source-code detail.

## Start with the authorities

Read `.github/copilot-instructions.md` before editing the wiki. For claims
about current APIs, tutorials, examples, data loading, or tests, consult the
sibling `../isetbio` checkout when it is available:

- `../isetbio/.github/copilot-instructions.md` for repository-wide code rules
- the matching `../isetbio/.github/skills/<topic>/SKILL.md` for code workflows
- `../isetbio/tutorials/`, `../isetbio/examples/`, and `../isetbio/validate/`
  for current runnable names and entry points

Do not duplicate MATLAB runtime, testing, or implementation instructions in
the wiki. If the code repository is unavailable, do not infer current behavior:
identify the claim as needing verification or use an authoritative ISETBio
source on the default branch. Confirm the branch with `git remote show origin`
rather than assuming its name; `ISETBio/isetbio` uses `main` as of this writing.

## Scope the update

1. Identify the requested pages and audience.
2. Read the affected page, `Home.md`, `_Sidebar.md`, and directly linked pages
   before proposing a reorganization.
3. Treat unlinked pages and overlapping material as review candidates. They may
   be deliberate historical material; do not add navigation, merge, rename, or
   delete pages without an explicit decision.
4. Make the smallest coherent update that resolves the requested documentation
   problem. Update Home or sidebar navigation only when the page's role in the
   learning path changes.

## Write for current ISETBio users

- Use clear, scientifically precise, concise prose. Explain assumptions and
  model limitations when they affect interpretation.
- Keep the principal learning path task-oriented: installation; scenes and
  optics; cone mosaics; eye movements and outer segments; RGC mosaics; tests
  and developer material.
- Clearly label supported, advanced or experimental, and historical or retired
  workflows. Keep retired material out of the normal learning path.
- Preserve useful scientific history through a clearly marked archival or
  redirect page rather than silently removing it.
- GitHub Wiki pages are a flat collection by default. Do not impose a generic
  directory taxonomy or YAML frontmatter unless the repository deliberately
  adopts one.

## Reference source and assets correctly

- Verify cited tutorial, example, public-function, and test-runner names in
  the current source tree.
- Link a source file with `blob/<default-branch>` and a source directory with
  `tree/<default-branch>`, after confirming the repository's actual default
  branch. A link using the wrong branch name is a GitHub 404. Do not introduce
  retired `isettools/` paths.
- Link a tutorial or example `.m` file through GitHub's ordinary `blob` view,
  which displays syntax-highlighted source. For a published `.html` counterpart,
  use `https://htmlpreview.github.io/?<blob-url-to-the-html-file>` because GitHub
  otherwise displays HTML source instead of rendering the page. Offer the `.m`
  source link alongside the rendered HTML link. Verify that the `.html` file is
  committed before linking it; do not infer its existence from the `.m` file.
  See ISETBio's `tutorial-example-authoring` skill for publication guidance.
- Verify relative wiki links and image paths against files in this repository.
- Use fenced `matlab` blocks for MATLAB examples when the language is known;
  do not guess a language merely to label a code block.

## Review before publishing

For a substantive change, check the affected internal links, GitHub source
links, image paths, and cited tutorial, example, and test names. Update related
navigation and screenshots when a page is substantially reorganized.

Report which claims were checked against the current ISETBio source and which
remain unverified. Do not state that an RGC type, test, tutorial, data
collection, or other workflow is supported unless the source confirms it.
