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

# Installation instructions
In order to be able to use the _sceneEye_ object, you will have to follow the instructions to install the pbrt2ISET toolbox. The following instructions have been tested on OSX and Linux, but not on Windows. In theory however, it should work. 

First, you will need to install [docker](https://docs.docker.com/). Docker allows you to run the rendering software on a pre-made "docker container" that is automatically copied onto your local machine. The advantage of using Docker is that you do not need to install any of the dependencies needed for the rendering, nor do you need to personally compile the ray-tracing software. This greatly simplifies the installation processing. For those of you who are curious about the internals to all this, see the "More Docker Info" header below.  

Secondly, you will need to clone or download the [pbrt2ISET](https://github.com/RenderToolbox/pbrt2ISET) repo and add it to your MATLAB path. 

Now you are ready to start rendering with ISETBIO!

# Tutorial scripts

We have a few tutorial scripts ready. [These tutorial scripts](https://github.com/RenderToolbox/pbrt2ISET/tree/master/tutorials) are currently located in the pbrt2ISET repo, since they require external tools to be run. The recommended first tutorial is called t_rayTracingIntroduction.m, and runs through the basics of using the sceneEye object.

# SceneEye 


# More Docker Info

For the majority of users, this information is probably unnecessary. But just for reference, you can find the source code for our modified version of PBRT, which we call pbrt-v2-spectral, [here](https://github.com/scienstanford/pbrt-v2-spectral). This is the code that is compiled on the docker container and contains the the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done primarily through refraction of rays as they travel through each surface and medium in the Navarro model of the human eye.  You can also find the docker commands that build the docker container containing pbrt-v2-spectral [here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 






