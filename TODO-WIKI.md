# ISETBio wiki update plan

Status: in progress. Home, Getting Started (merged with Installation),
Architecture, Data, 3D rendering/Human optics 3D, the "For Developers"
section, the video pages, and initial sidebar/navigation cleanup have been
rewritten and pushed. Tutorials, Examples, Cone mosaic/Eye movements
content, RGC content, and the developer/documentation-standards pages
(Class/Function/Tutorial-Documentation) are still pending.

Scope: reorganize the ISETBio wiki around a current, task-oriented learning
path; replace obsolete APIs and repository paths; curate tutorials and examples
from the updated `../isetbio` repository; document current data and testing
workflows; and preserve useful older material as clearly marked history.

## Next session

- **Illustrate tutorial computations with `iePublish`.** Use `iePublish`
  (in ISETCam, `utility/iePublish.m`, shared across the ISET toolboxes) to
  render a few of ISETBio's tutorial computations as published HTML for
  the wiki, rather than only linking `.m` source. First candidate: creating
  a `cMosaic` and rendering an image onto it (the `t_cMosaicBasic.m` /
  existing `t_cMosaicBasic.html` territory from the tutorial table in
  section 2 above) - confirm whether to republish that tutorial with
  `iePublish` or treat it as an example of the pattern to apply to other
  tutorials. See the `tutorial-example-authoring` skill in the ISETBio
  repository for current publication guidance before generating new HTML.

  Three more computations to illustrate the same way, each with a
  candidate source tutorial checked against the current repository:

  - **A stimulus with an eye-movement pattern.**
    `tutorials/eyemovement/t_fixationalEM.m` is the basic starting point
    (not `SkipFile`). `t_fixationalEyeMovementsAndConeMosaicVideo.m` is a
    closer match to "stimulus + eye movements". It no longer carries
    `% SkipFile` and runs in every pass (2026-12) - review its output
    before using it as a published illustration.
  - **A simple RGC calculation.**
    `tutorials/mrgc/t_mRGCMosaicBasicComputation.m` looks like the
    simplest compute-oriented mRGC tutorial. Like most of
    `tutorials/mrgc/` it now carries `% SkipUnlessFull` and passes in a
    full-mode run (2026-12; see section 7 above) - inspect its output
    before treating it as a first-copy example, or pick a smaller
    hand-built calculation instead.
  - **Foveal vs. peripheral cone mosaic responses.**
    `tutorials/cmosaic/t_cMosaicOffAxis.m` and
    `tutorials/cmosaicrect/t_cmosaicRectSizeEccentricity.m` (which already
    has a published `.html`) both look like direct matches and neither is
    `SkipFile`.

## Working principles

- Treat `../isetbio` as the source of truth for APIs, tutorials, examples,
  data loading, and tests. Its default branch is currently `main`.
- Keep durable user orientation in the wiki. Link to current source, repository
  docs, and task-specific skills for operational and implementation detail.
- Verify every cited file and directory before publishing a link. Use
  `blob/main` for files and `tree/main` for directories.
- Prefer a rendered tutorial HTML link, followed by its source link in
  parentheses, when a committed `.html` counterpart exists:
  `[tutorial](https://htmlpreview.github.io/?<blob-url>) ([source](<m-file-url>))`.
  Otherwise link the `.m` source directly; do not infer that HTML exists.
- Clearly distinguish supported workflows from advanced, slow, external-data,
  skipped, under-development, historical, and retired material.
- Preserve useful page history with renames or short redirect stubs rather than
  silently deleting pages.
- Keep the wiki flat, as GitHub Wikis are, while using `_Sidebar.md` to express
  the learning path.

## Evidence from the current repositories

This plan was prepared against the local repositories on 2026-08-23.

- `isetbio` default branch: `main`.
- ISETCam is a required dependency and supplies shared utilities such as
  `ieInit`, `ieTestReport`, and the tutorial/example execution machinery.
- Current public test runners are `isetbioUnitTest`, `isetbioTutorialTest`, and
  `isetbioExampleTest` under `validate/`. Focused runners exist for cones, eye
  movements, ganglion cells, optical images, and data.
- Current cone-mosaic workflows center on `cMosaic`; `coneMosaicRect` remains
  available. `coneMosaicHex` should leave the active learning path.
- Current eye-movement workflows use `fixationalEM`; the legacy `emCreate`,
  `emGet`, and `emSet` API has been removed.
- Current retinal ganglion-cell simulation uses `mRGCMosaic`. The legacy
  `rgcLayer`, `rgcMosaic`, bipolar-layer, LNP, and GLM pages do not describe the
  supported path.
- Large cone and midget-RGC mosaic data moved to the Stanford Digital
  Repository deposit `isetbio-mosaics` and are downloaded on demand into
  `data/sdr/isetbio-mosaics/`. RemoteDataToolbox is deprecated.
- Four published tutorial HTML files currently exist:
  `t_cMosaicBasic.html`, `t_cMosaicHarmonic.html`, `t_cMosaicPlots.html`, and
  `t_cmosaicRectSizeEccentricity.html`. `t_cMosaicHarmonic.html` has no matching
  current `.m` tutorial and should be reviewed as a potentially stale artifact
  before the wiki links it.
- Every routine `tutorials/sceneEye/t_eye*.m` tutorial carries `% SkipFile`.
  As of 2026-12, ten mRGC tutorials carry `% SkipUnlessFull` and pass in
  `isetbioTutorialTest('mode','full')`; `t_mRGCMosaicSynthesizeAtStage1.m`
  still carries `% SkipFile`. They can still be useful reading material,
  but the wiki must not present them as ordinary, tested first-run tutorials.
- The current `tutorials/Contents.m` is only a short directory-level comment,
  not yet the promised complete tutorial catalogue.

## Current wiki assessment

The wiki contains 67 user-facing Markdown pages plus `_Sidebar.md` (the old
planning page made the preview count 68 before it was renamed and excluded).
It has useful scientific explanations and images, but much of its operational
guidance predates the current repository organization.

### High-priority issues

- `Getting-Started.md` links to a nonexistent `Methods` page and to the retired
  `master` branch. It says tutorials with “Introduction” in their names are the
  entry path, but most current tutorial names no longer follow that convention.
- `Installation.md` recommends removed tutorials and obsolete validation/data
  dependencies, including RemoteDataToolbox, UnitTestToolbox, and
  ExampleTestToolbox as user setup requirements.
- `Guided-tutorials.md` labels itself incomplete and cites numerous moved or
  removed tutorials.
- `ISETBIO-data.md` still documents RemoteDataToolbox instead of the SDR-backed
  on-demand cache.
- `Validation.md` describes the retired validation infrastructure rather than
  the current runners in `validate/`.
- Cone-mosaic and eye-movement pages feature `coneMosaicHex` instead of
  `cMosaic` and `fixationalEM`.
- The main RGC page mixes current and obsolete material, uses `tree/main` URLs
  for individual files, and cites tutorials that are all currently skipped.
- 3D optics pages point to retired ISET3D/PBRT-v3 paths and old `isettools/`
  locations. Current sceneEye guidance must be coordinated with ISET3D.
- The Home page contains useful goals and history but has stale utility links,
  an incomplete sentence introducing videos, and no concise current start
  route.

### Link and navigation audit

The current local preview reports unresolved links in the sidebar and in pages
covering 3D rendering, cone mosaics, retinal images, and scenes. The preview
previously normalized case, underscores, and hyphens, which masked additional
filename errors; it has been changed to exact matching.

Known examples include:

- Sidebar targets `ISETBIO-Data` and `bipolar` do not exactly match page
  filenames.
- `3d-rendering` and `3d-image-formation` do not match the actual capitalization.
- Retinal-image and scene index pages link to pages that do not exist.
- Many source URLs use `blob/master`, `tree/master`, removed `isettools/`
  directories, or `tree/main` for individual files.
- `fixactionalEM.md` is empty and its filename is misspelled.

Re-run the stricter preview after each update batch to establish the complete
exact-match list.

## Proposed information architecture

Keep scientific concepts visible, but organize the main path around what a new
user does:

```text
Home
Getting Started
Tutorials
  Visual stimulus and retinal image
  Cone mosaics
  Eye movements
  Outer-segment current
  Retinal ganglion-cell mosaics
Examples
Core Models
  Scenes, stimuli, and optical images
  Human optics and wavefronts
  Cone mosaics
  Eye movements
  Outer segments
  Retinal ganglion-cell mosaics
Data
Testing
Videos and Other Resources
Developer Information
Legacy Reference
```

`Tutorials` and `Examples` should be separate because the current ISETBio
authoring convention distinguishes short teaching scripts (`tutorials/`) from
longer adaptable analyses (`examples/`). Topic pages can link to both where
that is clearer than maintaining two fully parallel hierarchies.

## Page plans

### 1. Home and onboarding

- Keep the icon, big-picture image, scientific goals, limitations, status, and
  citation. Tighten the prose and add a prominent `Getting Started` route.
- Move the long satellite/utility repository lists to a Resources page, keeping
  only the most important integrations on Home.
- Rewrite `Getting-Started.md` as the new-user path: prerequisites, initialize
  MATLAB, run one compact tutorial, understand first-use SDR downloads, and
  choose the next topic.
- Merge the durable parts of `Installation.md` into Getting Started or retain
  Installation as a short prerequisite page. Remove obsolete toolboxes and
  removed tutorial names.
- Verify the supported MATLAB release statement against current project policy
  before retaining it.

### 2. Tutorials

Replace `Guided-tutorials.md` with a concise `Tutorials.md` landing page and
curated paths based on files that exist now. Candidate starting points:

| Topic | Suggested opening | Follow-on material | Notes |
| --- | --- | --- | --- |
| Cone mosaics | `tutorials/cmosaic/t_cMosaicBasic.m` | `t_cMosaicPlots.m`, `t_cMosaicGenerate.m`, `t_cMosaicOffAxis.m` | Basic and plotting tutorials already have HTML |
| Eye movements | `tutorials/eyemovement/t_fixationalEM.m` | `t_fixationalEyeMovementsTypes.m`, `t_fixationalEyeMovementsCharacterize.m` | The video tutorial now runs in every pass (2026-12), but is still not the best first link |
| Outer segments | `tutorials/outersegment/t_linearFilters.m` | `t_osLinearize.m`, `t_osFoveaPeriphery.m`, `t_osNoise.m` | Explain linear vs. biophysical models |
| Optical-image sequences | `tutorials/oisequences/t_oiSequence.m` | `t_oisCreate.m`, `t_oisHarmonic.m` | Current dynamic retinal-image path |
| Human optics | `tutorials/optics/t_humanLineSpreadOI.m` | wavefront and adaptive-optics tutorials | Separate ISETCam-owned general optics from ISETBio-specific human calculations |
| mRGC mosaics | `tutorials/mrgc/t_mRGCMosaicBasic.m` | compute, inspect, visualize, checkerboard, dynamic, synthesis | Run only in full mode (`% SkipUnlessFull`, 2026-12); label this path advanced until reviewed |
| sceneEye | `tutorials/sceneEye/t_eyeIntro.m` | FOV, focal distance, depth of field | All currently skipped; coordinate setup and ownership with ISET3D |

For each cited tutorial:

- verify the filename, header, `% SkipFile` status, data dependencies, and
  selected test-runner behavior;
- link a committed HTML rendering through `htmlpreview.github.io` when one
  exists, with the `.m` source link beside it;
- consider publishing the strongest opening tutorials with `iePublish` after
  they pass review;
- do not use `underDevelopment` scripts as first-copy examples.

The repository's `tutorials/Contents.m` should eventually become a real
catalogue or point to generated documentation, but that is an ISETBio source
task rather than a wiki-only change.

### 3. Examples

- Add an `Examples.md` index explaining that examples are longer, adaptable
  workflows rather than introductory lessons.
- Curate representative examples for cone mosaics, human optics, eye
  movements, outer segments, recipes, sceneEye, and ISET3D integration.
- Verify every example with `isetbioExampleTest` status before recommending it.
- Mark resource-heavy, skipped, publication-specific, or exploratory scripts.
- Avoid presenting the entire `examples/` directory as a flat list; link its
  source directory for completeness.

### 4. Scenes, stimuli, retinal images, and optics

**Decision (2026-08-23):** general scene and optical-image mechanics belong
in the ISETCam wiki, not here, now that ISETBio requires ISETCam as a
dependency. The ISETCam wiki has not been updated yet, so we cannot yet link
to specific rewritten pages there - but the direction is to stop duplicating
that material in ISETBio's wiki and instead keep only what is specific to
ISETBio: human optics/wavefront calculations, retinal-irradiance
interpretation, and how scenes/OIs feed ISETBio-specific models
(cone mosaics, eye movements, RGC mosaics).

- Do not describe generic scene creation, OI computation, or display/sensor
  mechanics here; that is ISETCam pipeline material. Once the ISETCam wiki
  is updated, link to it instead.
- Consolidate `Scenes.md`, `Scene-pages.md`, `Scene-1.md`, `2D-scenes.md`,
  `Retinal-image.md`, `Retinal-image-pages.md`, `OI-Sequences.md`, and
  optical-image object-documentation fragments into a much shorter set of
  pages (or a single page) that states what ISETBio adds on top of ISETCam,
  and links out for the rest. Expect significant page count reduction here,
  not a like-for-like rewrite.
- Keep ISETBio-specific optics (human wavefront aberrations, adaptive-optics
  measurements, retinal-image interpretation for biology) here; do not move
  that to ISETCam.
- Rewrite or redirect the PBRT-v3-era 3D pages using current ISET3D sceneEye
  documentation. Do not copy current Docker procedures into ISETBio's wiki.
- Until the ISETCam wiki is updated, it is fine to link to the ISETCam
  *repository* source (`https://github.com/ISET/isetcam`) for a mechanic that
  has no wiki page yet, rather than leaving it undocumented or duplicating it
  here.

**Done (2026-08-23):** the ISET3D wiki has now been drafted
(`https://github.com/ISET/iset3d/wiki`), so the 3D-rendering pages were
updated ahead of the rest of this section. `3D-rendering.md` now only points
to ISET3D (Getting Started, Recipe Workflow, Local/Remote rendering,
sceneEye API) and no longer describes Docker/PBRT/cloud-rendering mechanics.
`Human-optics-3d.md` keeps the ISETBio-specific content: what `sceneEye`
computes for vision modeling (accommodation, pupil diameter, eccentricity),
how the returned OI feeds ISETBio's cone/RGC pipeline, the paper citation,
and current `% SkipFile` status of ISETBio's `tutorials/sceneEye/` scripts.
`3D-Image-Formation.md`, an orphaned page duplicating both, is now a short
redirect stub. Rule going forward: material about *rendering* a 3D scene
belongs in the ISET3D wiki; material about the *human eye / retinal image*
produced from it belongs here.

### 5. Cone mosaics and eye movements

- Make `cMosaic` the principal cone-mosaic page and describe
  `coneMosaicRect` as the supported rectangular alternative.
- Merge useful material from the many `Cone-mosaic-*` pages into a small set of
  conceptual pages plus curated tutorials.
- Move `Cone-Mosaic-Hex.md` and old `coneMosaicHex` class documentation to the
  legacy index unless current source confirms a supported compatibility role.
- Rewrite `Eye-movements.md` around `fixationalEM`, current path generation,
  and integration with `cMosaic`/`coneMosaicRect`.
- Correct or retire the empty misspelled `fixactionalEM.md` page.

### 6. Outer segments

- Consolidate `Outer-Segment.md`, `Absorptions-to-current.md`, and the outer-
  segment object pages around the current `outerSegment`, `osLinear`, and
  `osBioPhys` models.
- Use the current tutorials to explain model choice, adaptation, noise, and
  foveal/peripheral differences without duplicating method internals.
- Replace pinned historical `isettools/outersegment` source links with current
  paths, or retain them only in a clearly historical note.

### 7. Retinal ganglion-cell mosaics

- Make one concise mRGC page the authoritative entry point for supported RGC
  simulation.
- State the current scope and limitations accurately: pre-baked ON-midget
  circuits, current center/surround behavior, and modest-contrast linear
  computations where applicable.
- Explain first-use SDR download expectations and link
  `docs/sdr-mosaic-data.md` for cache details.
- Replace `tree/main` tutorial links with file links and reconcile every listed
  filename with the current `tutorials/mrgc/` directory.
- Treat the skipped tutorial set as advanced pending review; do not imply that
  the routine tutorial runner executes it.
- Link current tests and `docs/rgc-watson.md` where scientifically useful.
- Archive legacy `rgcLayer`, `rgcMosaic`, bipolar-layer, LNP, GLM, and retinal-
  architecture pages after retaining any useful scientific history.

### 8. Data

- Rewrite `ISETBIO-data.md` from `docs/sdr-mosaic-data.md` and
  `docs/major-changes.md`.
- Explain transparent first-use downloads, cache location, checksum validation,
  cache removal, `mosaicLoad('list')`, and full-deposit mirroring at a user
  level.
- Distinguish cone lattices, mRGC lattices, serialized cone mosaics, pre-baked
  mRGC circuits, and locally generated overrides.
- Retire RemoteDataToolbox instructions and link the permanent SDR PURL.
- Preserve detailed deposit-maintainer procedures in repository docs/skills,
  not in the main user path.

### 9. Testing and validation

- Replace `Validation.md` and `Installation-and-Configuration-for-Validation.md`
  with a `Testing.md` page centered on:
  `isetbioUnitTest`, `isetbioTutorialTest`, and `isetbioExampleTest`.
- Explain focused subsystem runners, `core` versus `full`/`FullOnly`,
  `selection`, `start`, `% SkipFile`, checkpoint output, and `ieTestReport` only
  to the depth useful to users and contributors.
- Link the `matlab-testing` skill for operational detail.
- Remove RemoteDataToolbox and old external test-toolbox setup unless a current
  source dependency proves it is still required.
- The updated repository references `docs/testing.md`, but that file is absent
  from the current checkout. Track creation or correction of that source doc as
  a repository documentation issue before making it the wiki's authority.

### 10. Developer and historical material

- Refresh `Developer-Information.md` around current repository instructions,
  skills, testing, documentation, and tutorial/example authoring.
- Review `Class-Documentation.md`, `Function-Documentation.md`,
  `Tutorial-Documentation.md`, naming guidance, commit hooks, and old internal
  architecture pages. Keep only guidance that still matches current practice.
- Create `Legacy-Reference.md` as an index to preserved pages for
  `coneMosaicHex`, old RGC/bipolar models, historical class documentation,
  speculative retina/LGN/V1 architecture, and retired infrastructure.
- Keep development and historical pages out of the normal sidebar path.

## Suggested sequencing

1. **Baseline audit and tools.** Finish the exact-link inventory; validate the
   updated wiki skills and preview script; record current page classifications.
2. **Home and Getting Started.** Establish the new-user route and remove the
   dead `Methods` link.
3. **Installation and Data.** Update prerequisites and publish the SDR-backed
   data page early because first-run behavior depends on it.
4. **Tutorials.** Build the curated landing page, review each opening script,
   and add HTML preview links where published files exist.
5. **Examples.** Add a separate curated index after the tutorial path is clear.
6. **Core model pages.** Update scenes/OI/optics, cone mosaics, eye movements,
   outer segments, and mRGC mosaics one topic at a time.
7. **Testing.** Replace the validation pages after resolving the missing
   `docs/testing.md` source-document issue.
8. **Developer and legacy reference.** Archive superseded workflows and retain
   useful scientific history.
9. **Sidebar and publication pass.** Rebuild navigation, run exact internal-link
   checks, validate source and image links, and perform newcomer walkthroughs.

## Decisions (2026-08-23)

- Scene/optical-image mechanics move conceptually to the ISETCam wiki (not
  yet updated); ISETBio's wiki keeps only ISETBio-specific material. See
  section 4 above.
- The ISETBioLiveScript repository is being retired - the user is removing
  the live scripts from that repository in favor of tutorials (and possibly
  examples). Live-script references have been removed from this wiki's
  navigation and `Live-Scripts.md` marked historical/retired.
- The `isetvalidate` repository is not part of the current supported
  workflow; do not reference it as a user or contributor dependency. Current
  testing runs through `isetbioUnitTest`, `isetbioTutorialTest`, and
  `isetbioExampleTest` in `validate/`.
- Retinal mosaic data reliance on the SDR (`isetbio-mosaics` deposit) is
  confirmed as the supported path; RemoteDataToolbox is retired for this
  purpose (already reflected in `ISETBIO-data.md`).
- Installation merged into Getting Started (resolves the open decision below
  about whether they stay separate). `Installation.md` is now a short
  redirect stub; the sidebar's separate `Installation` entry was removed.
- `Compute-overview.md` ("Compute methods") retired - it was an unfinished
  placeholder; per-object pages now cover their own compute methods.
- The "Scenes and stimuli" nav section is gone. `Scenes.md`, `2D-scenes.md`,
  `Scene-pages.md`, and `Scene-1.md` were generic ISETCam scene mechanics
  with no ISETBio-specific content; `Scenes.md` is now a short pointer to
  the ISETCam wiki, and the other three are redirect stubs to it.
  `Cone-isolating-stimuli.md` (genuinely ISETBio/vision-science content, not
  generic scene mechanics) moved to a sub-item under `Cone mosaic` instead
  of being retired with the rest of that section.
- The main learning path in the sidebar now starts at
  `Retinal image (OI)` right after Getting Started/Architecture/Tutorials.
- `OI-Sequences.md` was mislabeled "Human optics 2D" in the sidebar (it is
  actually about dynamic/time-varying stimuli, unrelated to human optics)
  and was not linked from any of the pages that use the concept
  (`Eye-movements.md`, `Cone-mosaic-computing.md`, `Time.md` all use
  `oisCreate`/`oiSequence` without linking to it). Relabeled to "OI
  sequences - dynamic stimuli" in the sidebar and added cross-links from
  those three pages.
- **For Developers section (2026-08-23):** decided that a single canonical
  "For Developers" home should eventually live in the ISETCam wiki (not yet
  written); ISETBio's wiki keeps only ISETBio-specific developer notes and
  points to ISETCam's conventions (its `Programming` wiki page, which
  already exists and is current) rather than duplicating them.
  `Developer-Information.md` rewritten as a short landing page on this
  basis. `Validation.md` rewritten around the current `isetbioUnitTest`/
  `isetbioTutorialTest`/`isetbioExampleTest` runners (retiring the
  RemoteDataToolbox/UnitTestToolbox/`ieValidateFullAll` content - confirmed
  those functions no longer exist in the current source). `CommitHooks.md`
  marked historical (2014-era paths) rather than rewritten, since a current
  pre-commit setup was not verified. `Documentation-Variables.md` retired
  as a redundant stub. `Class-Documentation.md`, `Function-Documentation.md`,
  and `Tutorial-Documentation.md` were not reviewed today - still pending
  for the "Developer and historical material" phase (section 10 below).

## Open decisions

- Whether topic pages should combine tutorials and examples, or whether
  Examples should remain fully parallel to Tutorials.
- Which current tutorials should be reviewed and published to HTML first.
- How much sceneEye setup belongs here versus links to the ISET3D wiki.
- Whether the old `TODO.md` URL needs a redirect stub after this page's rename
  to `TODO-WIKI.md`. This planning file should remain excluded from normal wiki
  preview/navigation either way.

## Completion checks

- No unresolved exact-match internal wiki links.
- Sidebar targets correspond exactly to page filenames.
- Source links use the confirmed default branch and `blob` versus `tree`
  correctly; published HTML links use `htmlpreview.github.io`.
- Every cited tutorial/example exists and its skip/dependency status is stated
  accurately.
- No active page directs users to RemoteDataToolbox, retired `isettools/`
  paths, `coneMosaicHex`, legacy RGC APIs, or removed tutorial names as a
  supported workflow.
- Images and diagrams render after page moves or merges.
- Newcomer walkthroughs succeed for installation, one cone-mosaic tutorial,
  one eye-movement/outer-segment path, one data download, and one mRGC path
  with its advanced/skipped status clearly explained.
