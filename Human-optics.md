In combination with the [iset3d](https://github.com/isetcam/iset3d/wiki) repository, it is possible to render virtual, 3D scenes through a model of the human optics. Specifically, we:

1. Load a synthetic, 3D scene from a library of scenes.
2. Set the rendering parameters.
3. Use a customized ray-tracing software to trace light rays from the scene, through a geometrically and spectrally realistic optics model of the human eye ([accommodated Navarro model](https://www.osapublishing.org/josaa/abstract.cfm?uri=josaa-2-8-1273)), and onto the retina. 
4. Return the "retinal irradiance" (optical image), which can be used with the ISETBIO modeling tools (e.g. cones, RGC, etc.).

The rendering methods for 3D scenes are encapsulated in the ISETBIO "sceneEye" object. Because 3D rendering requires certain external tools, you must also install the  pbrt2ISET toolbox described in the [3d rendering section](3d-rendering). The pbrt2ISET methods handle the interface between MATLAB and the ray-tracing software.

# Installation instructions
To render in 3D and use the _sceneEye_ object, follow install 

* [pbrt2ISET toolbox](https://github.com/RenderToolbox/pbrt2ISET/wiki). 
* docker

Installation instructions are have been tested extensively on OSX and Linux (Ubuntu), but little on Windows or Red Hat.

# Tutorial scripts
We have a [few tutorial scripts](https://github.com/RenderToolbox/pbrt2ISET/tree/master/sceneEyeTutorials) in the pbrt2ISET repo. We recommend starting with [t_rayTracingIntroduction.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/tutorials/t_rayTracingIntroduction.m), which runs through the basics of using the sceneEye object.

# SceneEye 
The virtual 3D scene and human optics along with the rendering parameters, are defined in the [sceneEye object](https://github.com/isetbio/isetbio/tree/master/isettools/sceneEye). To create a new sceneEye object, call it with a string defining the PBRT scene you would like to render. For example:

    myScene = sceneEye('numbersAtDepth');

This constructor creates a new sceneEye object, myScene, of the "numbersAtDepth" scene.

The sceneEye parameters you are likely to change are:

* Where the eye is located within the scene, in millimeters (`myScene.eyePos`)
* Where the eye is pointing in the scene, in millimeters (`myScene.eyeTo` and `myScene.eyeUp`)
* Where the eye is accommodated, in diopters (`myScene.accommodation`)
* The pupil diameter, in millimeters (`myScene.pupilDiameter`)
* The FOV of the rendered retinal image and it's resolution (`myScene.fov` and `myScene.resolution`). Note that the retinal image can only be square, at the moment. 
* The eccentricity of the retinal image (`myScene.eccentricity`).
* The quality of the rendering (`myScene.numRays` and `myScene.numBounces`). These parameters lead to a tradeoff between speed and realism/noise in the final rendered image, and is a consequence of using 3D graphics ray-tracing. 

These parameters are further described in the help documentation for sceneEye. In addition, examples and details on changing these parameters can be found in the tutorial scripts mentioned above. 

After you have set the parameters, you can generate the retinal irradiance and render it as follows: 
```
myScene.name = 'testExample'; 
myOI = myScene.render; 
vcAddAndSelectObject(myOI); 
oiWindow;
```







