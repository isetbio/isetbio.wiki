# ISETBio Wiki Refactoring TODO

This page tracks the planned refactoring of the ISETBio wiki. Keep the scope
focused on user-facing documentation. Verify current-code claims in the sibling
`../isetbio` repository before publishing them here.

## Working conventions

- Use the current ISETBio source tree as the authority for APIs, tutorials,
  examples, data loading, and tests.
- Link source files to `main`; do not add `master` or retired `isettools/`
  paths.
- Clearly distinguish supported workflows from advanced or experimental work
  and historical or retired material.
- Preserve useful scientific history through clearly marked archival or
  redirect pages.

## 1. Information architecture and navigation

- [ ] Agree on the primary user journey: installation; scenes and optics; cone
  mosaics; eye movements and outer segments; RGC mosaics; tests and developer
  material.
- [ ] Refresh `Home.md` as the project's overview: retain its images, link
  collections, and discussion of goals while adding a concise route into the
  task-oriented learning path. Do not reduce it to a bare launch page.
- [ ] Rebuild `_Sidebar.md` around the agreed structure.
- [ ] Replace or remove the dead `Methods` route in `Getting-Started.md`.
- [ ] Inventory empty, duplicate, unfinished, and historical pages; classify
  each as keep, update, archive, redirect, or retire from navigation.
- [ ] Keep development and historical pages out of the normal learning path.

## 2. Installation, data, and validation

- [ ] Update `Installation.md` for the current ISETCam dependency and setup.
- [ ] Rewrite `ISETBIO-data.md` to describe SDR-backed, on-demand retinal
  mosaic data and the local cache.
- [ ] Rewrite `Validation.md` around `isetbioUnitTest`,
  `isetbioTutorialTest`, and `isetbioExampleTest`.
- [ ] Explain core versus `FullOnly` checks and network expectations at the
  appropriate level for users.
- [ ] Remove or clearly archive obsolete RemoteDataToolbox guidance.

## 3. Tutorials and examples

- [ ] Replace `Guided-tutorials.md` with curated, runnable tutorial paths.
- [ ] Use `tutorials/Contents.m` as the complete catalogue; keep the wiki
  focused on recommended starting points.
- [ ] Provide concise paths for scenes and optics, cone mosaics, fixational eye
  movements, outer segments, and mRGC mosaics.
- [ ] Identify advanced, slow, external-data, and under-development scripts
  explicitly rather than presenting them as ordinary first tutorials.
- [ ] Verify every cited tutorial and example filename and source link.

## 4. Cone mosaics, eye movements, and retinal images

- [ ] Update `Cone-mosaic.md` and `Cone-mosaic-computing.md` around current
  `cMosaic` and `coneMosaicRect` workflows.
- [ ] Retire `coneMosaicHex` from the active learning path and preserve any
  needed historical explanation.
- [ ] Update `Eye-movements.md` for `fixationalEM` and current cone-mosaic
  integration.
- [ ] Update retinal-image and optical-image-sequence pages with current
  tutorial references.
- [ ] Replace links to removed `tutorials/t_*` and `isettools/` paths.

## 5. Retinal ganglion-cell mosaics

- [ ] Make the mRGC page the authoritative entry point for supported RGC
  simulation.
- [ ] State the current model scope and limitations: pre-baked ON-midget,
  linear spatiochromatic circuits and modest-contrast stimuli.
- [ ] Document the recommended load, compute, and visualize workflow, including
  first-use SDR download expectations and local output preferences.
- [ ] Refresh the tutorial table to include current basic, visualization,
  checkerboard, dynamic-stimulus, and synthesis scripts.
- [ ] Link the current RGC golden-value and pre-baked-mosaic tests where useful.
- [ ] Archive or redirect legacy `rgcLayer`, `rgcMosaic`, bipolar-layer, LNP,
  and GLM workflow pages after deciding which scientific history to retain.

## 6. Developer and historical material

- [ ] Review developer guidance for current test, documentation, and data
  workflows.
- [ ] Decide which class/object documentation pages remain useful and which
  should redirect to source documentation or tutorials.
- [ ] Mark speculative bipolar, LGN, V1, and legacy RGC content as historical
  or under development.
- [ ] Refresh or remove stale commit-hook, old internal-architecture, and
  abandoned external-resource guidance.

## 7. Consistency and publication checks

- [ ] Check internal wiki links, GitHub source links, image paths, and sidebar
  links after each substantive batch.
- [ ] Check all source links use `blob/main` for files and `tree/main` for
  directories.
- [ ] Verify current-code claims against `../isetbio`; identify any claims that
  could not be verified.
- [ ] Review screenshots and diagrams when their surrounding workflow changes.
- [ ] Do a final newcomer walkthrough: installation, a cone-mosaic computation,
  and a pre-baked mRGC computation.
