# 3D rendering

ISETBio can compute the retinal image formed by a 3D scene, using the
`sceneEye` object and ray-tracing tools implemented in
[ISET3D](https://github.com/ISET/iset3d). Scene assets, ray-tracing setup,
Docker configuration, local vs. remote rendering, and the rendering-engine
API are ISET3D's domain and are documented there:

* [ISET3D wiki: Getting Started](https://github.com/ISET/iset3d/wiki/Getting-Started)
* [ISET3D wiki: Recipe Workflow](https://github.com/ISET/iset3d/wiki/Recipe-Workflow)
* [ISET3D wiki: Local rendering](https://github.com/ISET/iset3d/wiki/Local-rendering)
* [ISET3D wiki: Remote rendering](https://github.com/ISET/iset3d/wiki/Remote-rendering)
* [ISET3D wiki: Human Eye (sceneEye)](https://github.com/ISET/iset3d/wiki/Human-Eye-sceneEye) - the `sceneEye` object's rendering API

This wiki (ISETBio) covers only the human-optics and retinal-image side of
that pipeline - what the rendered retinal irradiance means for vision
modeling, and how it feeds ISETBio's cone mosaic and RGC tools. See
[Human optics 3D](Human-optics-3d).
