* Installing docker, accessing the PBRT docker containers

***
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, mostly focusing on using [Physically Based Rendering](http://www.pbrt.org/) to create quantitative three-dimensional scenes to serve as input to [ISET](http://www.imageval.com/). 

The RenderToolbox4 repository has many capabilities to support 3D model generation, and the pbrt2ISET repository is a restricted, and therefore simpler, effort in the same direction.
***

# Rendering 3D Scenes through the Human Eye
Using the ray-tracing tools mentioned above, we have added the ability to analyze 3D scenes. It allows us to do the following:
1. Load a synthetic, 3D scene from a library of scenes.
2. Use a customized ray-tracing software to trace light rays from the scene, through a geometrically and spectrally realistic optics model of the human eye, and onto the retina.
3. Return the "retinal irradiance" in the form of an optical image, which can be used with the rest of the ISETBIO modeling tools (e.g. cones, RGC, etc.).

The rendering tools are encapsulated in the "sceneEye" object in ISETBIO. However, because 3D rendering requires extra external tools, using this object requires an additional toolbox called pbrt2ISET. As described above, the pbrt2ISET repo handles the interface between MATLAB and the ray-tracing software we use.

In order to be able to use the _sceneEye_ object, you will have to follow the instructions to install the pbrt2ISET toolbox. You can find these instructions here. 


