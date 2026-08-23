# Human optics 3D (sceneEye)

ISETBio can compute the retinal spectral irradiance formed when a 3D scene
is viewed through a model human eye, rather than through the 2D optics
models used elsewhere in the toolbox. The `sceneEye` object traces rays
from a synthetic 3D scene through a geometrically and spectrally realistic
optics model of the human eye (the accommodated
[Navarro model](https://www.osapublishing.org/josaa/abstract.cfm?uri=josaa-2-8-1273),
among others) and returns the retinal irradiance as an ordinary ISETBio
optical image (OI). That OI can then be used with the rest of the ISETBio
pipeline - cone mosaic absorptions, photocurrent, RGC mosaics - exactly
like an OI produced from a 2D scene.

A full description of the method is in our paper: [_Ray tracing 3D
spectral scenes through human optics
models._](https://www.biorxiv.org/content/10.1101/589234v1)

## What is ISETBio-specific here

The parameters that matter for vision modeling are the ones that describe
the eye and the retinal sample, not the rendering engine:

* Where the eye is accommodated, in diopters (`accommodation`)
* Pupil diameter, in millimeters (`pupilDiameter`)
* The eccentricity of the retinal patch being rendered (`eccentricity`)
* The field of view and resolution of the rendered retinal image (`fov`,
  `resolution`)

Rendering-quality parameters (ray/bounce counts, scene assets, Docker/cloud
setup) belong to ISET3D; see [3D rendering](3D-rendering) and the
[ISET3D wiki's sceneEye page](https://github.com/ISET/iset3d/wiki/Human-Eye-sceneEye)
for the full API.

## Current tutorial status

`sceneEye` is implemented in [ISET3D](https://github.com/ISET/iset3d)
(`human/@sceneEye/`); ISETBio depends on it. ISETBio's own
[`tutorials/sceneEye/`](https://github.com/isetbio/isetbio/tree/main/tutorials/sceneEye)
scripts (`t_eyeIntro.m`, `t_eyeFOV.m`, `t_eyeFocalDistance.m`,
`t_eyeDoF.m`) currently all carry `% SkipFile` and are not run by the
routine tutorial test suite. Treat them as advanced reading rather than a
tested first-run path; coordinate any changes with ISET3D.
