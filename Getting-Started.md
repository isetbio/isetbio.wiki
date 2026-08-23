This page is the recommended starting route through ISETBio. The rest of
the sidebar has more detail on the main objects and computations; each of
those pages has text and code snippets showing how objects are set up and
methods applied.

## 1. Install

* Download [ISETCam](https://github.com/ISET/isetcam), a required
  dependency, and [ISETBio](https://github.com/isetbio/isetbio), and add
  both to your Matlab path.
* ISETBio uses methods from the Statistics and Machine Learning, Image
  Processing, and Signal Processing Matlab toolboxes.
* No specific Matlab version is required; we aim to support releases from
  roughly the last three years on a best-effort basis.

We have found the [GitHub Desktop application](https://desktop.github.com/)
effective for downloading and managing GitHub repositories; some of us like
[Git Tower](https://www.git-tower.com/). From the command line, `git clone`
followed by periodic `git pull` is the simplest way to install and stay up
to date. If you want to develop extensively, consider forking the
repository. [Toolbox Toolbox](https://github.com/toolboxHub/ToolboxToolbox)
is another option: once installed, `tbUse('isetbio')` installs and
configures ISETBio and its dependencies.

Rendering scenes from 3D descriptions additionally requires
[ISET3D](https://github.com/ISET/iset3d/wiki) and
[Docker](https://github.com/RenderToolbox/pbrt2ISET/wiki/Installation); see
[3D rendering](3D-rendering). Most users can skip this unless they need it.

## 2. Run a tutorial

The best way to learn ISETBio is to run and read its tutorial scripts,
under
[`tutorials/`](https://github.com/isetbio/isetbio/tree/main/tutorials) in
the main repository. Tutorials are organized by topic (`cmosaic`,
`eyemovement`, `outersegment`, `oisequences`, `optics`, `mrgc`, and more).
A good first script, and a quick check that your installation works, is
[`t_cMosaicBasic.m`](https://github.com/isetbio/isetbio/blob/main/tutorials/cmosaic/t_cMosaicBasic.m).
See [Guided tutorials](Guided-tutorials) for a curated starting list.

The first time you run a tutorial that needs cone-mosaic or RGC-mosaic
data, ISETBio downloads it automatically from the Stanford Digital
Repository and caches it locally; see [ISETBIO-data](ISETBIO-data).

## 3. Explore a topic

Once you're comfortable running tutorials, the sidebar's topic pages
(scenes and stimuli, retinal image, cone mosaic, eye movements, RGC
mosaics) explain the underlying models in more depth and link to further
examples.

## Contributing

If you are contributing code, `isetbioUnitTest` runs the repository's core
unit suite; see [Validation](Validation) and the `matlab-testing` skill in
the ISETBio repository for details.

If you have suggestions about tutorials you would like to see - or that
you would like to contribute - please let us know by opening an issue on
the [isetbio repository](https://github.com/isetbio/isetbio/issues).
