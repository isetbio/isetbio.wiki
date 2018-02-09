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




