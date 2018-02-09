We have the ability to render virtual, 3D scenes through the human eye. Specifically, we:

1. Load a synthetic, 3D scene from a library of scenes.
2. Use a customized ray-tracing software to trace light rays from the scene, through a geometrically and spectrally realistic optics model of the human eye ([accommodated Navarro model](https://www.osapublishing.org/josaa/abstract.cfm?uri=josaa-2-8-1273)), and onto the retina. 
3. Return the "retinal irradiance" in the form of an optical image, which can be used with the rest of the ISETBIO modeling tools (e.g. cones, RGC, etc.).

The rendering tools are encapsulated in the ISETBIO "sceneEye" object. Because 3D rendering requires certain external tools, you must also install the pbrt2ISET toolbox [described in the 3d image rendering section](3d-image-rendering). The pbrt2ISET methods handle the interface between MATLAB and the ray-tracing software.

# Installation instructions
To use the _sceneEye_ object, follow the instructions to install the [pbrt2ISET toolbox](https://github.com/RenderToolbox/pbrt2ISET/wiki). Those instructions include both installing docker and the pbrt2iset repository. These methods have been tested extensively on OSX and Linux (Ubuntu), but little on Windows or Red Hat.

# Tutorial scripts
We have a [few tutorial scripts](https://github.com/RenderToolbox/pbrt2ISET/tree/master/sceneEyeTutorials) in the pbrt2ISET repo. We recommend starting with [t_rayTracingIntroduction.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/tutorials/t_rayTracingIntroduction.m), which runs through the basics of using the sceneEye object.

# SceneEye 
The [sceneEye object](https://github.com/isetbio/isetbio/tree/master/isettools/sceneEye) contains all parameters needed for rendering. It defines the virtual 3D scene and the human optics. 

When you create a new sceneEye object, you call it with a string defining the scene you would like to render. For example:

    myScene = sceneEye('numbersAtDepth');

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
We have a library of 3D scenes. If you have installed the RemoteDataToolbox, you can retrieve them using the piPBRT<> commands.  Here is the listing in February 2018. 
```
piPBRTList

  -- Artifacts in Current remote path [ /resources/scenes/pbrt/ ]---


***
11 artifacts 
***
                   ID                   Type             RemPath        
    ________________________________    _____    _______________________

    'ChessSet'                          'zip'    'resources/scenes/pbrt'
    'MultiObject-City-1-Placement-2'    'zip'    'resources/scenes/pbrt'
    'NumbersAtDepth'                    'zip'    'resources/scenes/pbrt'
    'SlantedBar'                        'zip'    'resources/scenes/pbrt'
    'plantsDusk'                        'zip'    'resources/scenes/pbrt'
    'sanmiguel'                         'zip'    'resources/scenes/pbrt'
    'teapot-area'                       'zip'    'resources/scenes/pbrt'
    'texturedPlane'                     'zip'    'resources/scenes/pbrt'
    'villaLights'                       'zip'    'resources/scenes/pbrt'
    'whiteScene'                        'zip'    'resources/scenes/pbrt'
    'yeahright'                         'zip'    'resources/scenes/pbrt'
```

# Rendering speed

Unfortunately, ray-tracing is, by its nature, a fairly slow process. The speed of the rendering depends primarily on:
1. The number of CPU cores in your machine
2. The size of your rendered image (`resolution`)
3. The parameters you've set for the render quality (`numRays`, `numBounces`). 

It is normal for rendering to take a few minutes for a small image, and up to hours for a large, high quality render. We always recommend rendering small images with a low number of rays first before rendering your final image. 

Although we are constantly on the look out for ways to speed up the rendering, our primary focus is still on simulating realistic retinal images. In pbrt2ISET, we are working on tools that allow you to render many images in parallel on Google Cloud, which may be of interest if you anticipate rendering a large number of images. 

# More Docker Info

For the majority of users, this information is probably unnecessary. But just for reference, you can find the source code for our modified version of PBRT, which we call pbrt-v2-spectral, [here](https://github.com/scienstanford/pbrt-v2-spectral). This is the code that is compiled on the docker container and contains the the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done primarily through refraction of rays as they travel through each surface and medium in the Navarro model of the human eye.  You can also find the docker commands that build the docker container containing pbrt-v2-spectral [here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 

# History
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, mostly focusing on using [Physically Based Rendering](http://www.pbrt.org/) to create quantitative three-dimensional scenes to serve as input to [ISET](http://www.imageval.com/). 

The RenderToolbox4 repository has many capabilities to support 3D model generation, and the pbrt2ISET repository is a restricted, and therefore simpler, effort in the same direction.



