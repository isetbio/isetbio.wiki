
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, mostly focusing on using [Physically Based Rendering](http://www.pbrt.org/) to create quantitative three-dimensional scenes to serve as input to [ISET](http://www.imageval.com/). 

The RenderToolbox4 repository has many capabilities to support 3D model generation, and the pbrt2ISET repository is a restricted, and therefore simpler, effort in the same direction.

# Rendering 3D Scenes through the Human Eye
Using the ray-tracing tools mentioned above, we have added the ability to render virtual, 3D scenes through the human eye. Specifically, we:
1. Load a synthetic, 3D scene from a library of scenes.
2. Use a customized ray-tracing software to trace light rays from the scene, through a geometrically and spectrally realistic optics model of the human eye ([accommodated Navarro model](https://www.osapublishing.org/josaa/abstract.cfm?uri=josaa-2-8-1273)), and onto the retina. 
3. Return the "retinal irradiance" in the form of an optical image, which can be used with the rest of the ISETBIO modeling tools (e.g. cones, RGC, etc.).

The rendering tools are encapsulated in the "sceneEye" object in ISETBIO. However, because 3D rendering requires extra external tools, using this object requires an additional toolbox called pbrt2ISET. As described above, the pbrt2ISET repo handles the interface between MATLAB and the ray-tracing software we use.

# Installation instructions
In order to be able to use the _sceneEye_ object, you will have to follow the instructions to install the pbrt2ISET toolbox. The following instructions have been tested on OSX and Linux, but not on Windows. In theory, the steps should be identical. 

First, you will need to install [docker](https://docs.docker.com/). Docker allows you to run the rendering software on a pre-made "docker container" that is automatically copied onto your local machine. The advantage of using Docker is that you do not need to install any of the dependencies needed for the rendering, nor do you need to personally compile the ray-tracing software. This greatly simplifies the installation processing. For those of you who are curious about the internals to all this, see the "More Docker Info" header below.  

Secondly, you will need to clone or download the [pbrt2ISET](https://github.com/RenderToolbox/pbrt2ISET) repo and add it to your MATLAB path. 

Now you are ready to start rendering with ISETBIO!

# Tutorial scripts

We have a few tutorial scripts ready. [These tutorial scripts](https://github.com/RenderToolbox/pbrt2ISET/tree/master/sceneEyeTutorials) are currently located in the pbrt2ISET repo, since they require external tools to be run. The recommended first tutorial is called [t_rayTracingIntroduction.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/tutorials/t_rayTracingIntroduction.m), and runs through the basics of using the sceneEye object.

# SceneEye 
The [sceneEye](https://github.com/isetbio/isetbio/tree/master/isettools/sceneEye) is an object that contains all parameters for the rendering process. You can think of it as a combination of the virtual 3D scene and the associated optics that we see it through. (In a way, it is analog to the normal scene object, but with the addition of 3D geometrical optics.)

When you create a new sceneEye object, you call it with a string defining the scene you would like to render. For example:

`myScene = sceneEye('numbersAtDepth');`

Creates a new sceneEye object called myScene of the "numbersAtDepth" scene.

The main parameters of sceneEye that a user would probably change would be:

* Where the eye is located within the scene, in millimeters (`myScene.eyePos`)
* Where the eye is pointing in the scene, in millimeters (`myScene.eyeTo` and `myScene.eyeUp`)
* Where the eye is accommodated, in diopters (`myScene.accommodation`)
* The pupil diameter, in millimeters (`myScene.pupilDiameter`)
* The FOV of the rendered retinal image and it's resolution (`myScene.fov` and `myScene.resolution`). Note that the retinal image can only be square, at the moment. 
* The eccentricity of the retinal image (`myScene.eccentricity`).
* The quality of the rendering (`myScene.numRays` and `myScene.numBounces`). These parameters lead to a tradeoff between speed and realism/noise in the final rendered image, and is a consequence of using 3D graphics ray-tracing. 

Many of these parameters have more detailed descriptions located in the help documentation for sceneEye. In addition, examples and details on changing these parameters can be found in the tutorial scripts mentioned above. 

After you have set all the parameters to your liking, to generate the retinal irradiance you would name your scene and then render it as follows: 
```
myScene.name = 'testExample'; 
myOI = myScene.render; 
vcAddAndSelectObject(myOI); 
oiWindow;
```
# Scene Library
We have a library of 3D scenes that you can render. Currently, they are as follows:

TODO: Finish this!

# Rendering speed

Unfortunately, ray-tracing is, by its nature, a fairly slow process. The speed of the rendering depends primarily on:
1. The number of CPU cores in your machine
2. The size of your rendered image (`resolution`)
3. The parameters you've set for the render quality (`numRays`, `numBounces`). 

It is normal for rendering to take a few minutes for a small image, and up to hours for a large, high quality render. We always recommend rendering small images with a low number of rays first before rendering your final image. 

Although we are constantly on the look out for ways to speed up the rendering, our primary focus is still on simulating realistic retinal images. In pbrt2ISET, we are working on tools that allow you to render many images in parallel on Google Cloud, which may be of interest if you anticipate rendering a large number of images. 

# More Docker Info

For the majority of users, this information is probably unnecessary. But just for reference, you can find the source code for our modified version of PBRT, which we call pbrt-v2-spectral, [here](https://github.com/scienstanford/pbrt-v2-spectral). This is the code that is compiled on the docker container and contains the the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done primarily through refraction of rays as they travel through each surface and medium in the Navarro model of the human eye.  You can also find the docker commands that build the docker container containing pbrt-v2-spectral [here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 






