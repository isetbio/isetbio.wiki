* ISETBIO can calculate the retinal spectral irradiance of a 3D scene
* [3d scene rendering](https://github.com/isetbio/isetbio/wiki/3D-rendering) describes generating scene spectral radiance
* The sceneEye object applies the [Navarro model](https://www.osapublishing.org/josaa/abstract.cfm?uri=josaa-2-8-1273) of accommodated human optics and returns the retinal spectral irradiance.

***

# Installation
3D optics calculations use both isetbio and [iset3d](https://github.com/isetcam/iset3d/wiki). See the installation instructions there.  Note: that toolbox requires that you install Docker on your computer.

Installation instructions are have been tested extensively on OSX and Linux (Ubuntu), but little on Windows or Red Hat.

# Tutorials
We have a [few tutorial scripts](https://github.com/ISETCAM/iset3d/blob/master/sceneEyeTutorials) in the iset3d repo. The script [t_rayTracingIntroduction.m](https://github.com/ISETCAM/iset3d/blob/master/sceneEyeTutorials/t_rayTracingIntroduction.m) runs through the basics of using the sceneEye object.

The basic steps of the calculation are:

* Create a sceneEye object
* Specify a 3D scene that can be rendered using iset3d (PBRT)
* Set the rendering parameters.
* Use the sceneEye.render method to trace scene rays through the Navarro optics model

The calculation returns a geometrically accurate spectral irradiance at the retina in an ISETBIO optical image. The returned oi structure can be used with the ISETBIO modeling tools (e.g. cones, RGC, etc.).

# SceneEye 
The virtual 3D scene and human optics rely on the [sceneEye object](https://github.com/isetbio/isetbio/tree/master/isettools/sceneEye). This is a special type of optics that includes enough information to invoke the 3D ray tracing software.

To create a new sceneEye object, call it with a string defining the PBRT scene you would like to render. For example:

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

These parameters are further described in the help documentation for sceneEye. Further details on on the parameters can be found in the [tutorial scripts](https://github.com/ISETCAM/iset3d/blob/master/sceneEyeTutorials). 

After you have set the parameters, you can generate the retinal irradiance and render it as follows: 
```
piDockerConfig;                        % Makes sure docker environment is configured.
myScene = sceneEye('numbersAtDepth');  % Create the sceneEye object and identify the scene
oi = myScene.render;                   % Render it
ieAddObject(oi); oiWindow;             % Bring up the OI window
```

# NOTES

Eye movements

Stereo simulations

Accommodation simulations







