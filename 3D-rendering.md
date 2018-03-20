Simulating three-dimensional scenes enables us to learn more about the impact of depth on image encoding.  Further, it provides a way to create stereo image pairs for understanding binocular vision.

We create three-dimensional scenes using the computer graphics methods implemented in the [iset3d toolbox](https://github.com/isetcam/iset3d/wiki). This toolbox works with the [scene eye model](3d-image-formation) methods to trace rays from the scene through a model of the human cornea and lens and create an optical image. That spectral irradiance image is encoded by the [cone mosaic](Cone mosaic).

The main explanation of how to model 3D images is the [iset3d wiki](https://github.com/isetcam/iset3d/wiki). We describe a few tips here.

## SceneEye class
The **sceneEye** class is a special type of scene object. While the scene structure defines the 2D spectral radiance, the sceneEye class contains PBRT parameters necessary to call the docker container that renders the optical image.  

The ISETBIO repository includes a small number of scenes that are useful for testing the sceneEye object.

* **numbersAtDepth**, 3D numbers placed at different distances from the eye. The value of the number indicates the distance, in millimeters. Each number is scaled in size based on its distance so that together, the numbers appear to be the same size on the retina. 
* **chessSet**, a to-scale chess set with a ruler placed in the middle of the board. The default eye is placed near the edge of the board looking through the chess pieces. 
* **texturedPlane**, a blank plane that is placed perpendicular to the optical axis so that it is facing the eye. 

This example creates a sceneEye object and then invokes the render method to produce the optical image structure.
```
if ~piDockerExists, piDockerConfig; end   % Make sure docker is installed on your path
myScene = sceneEye('numbersAtDepth');
myOI    = myScene.render;
ieAddObject(myOI); oiWindow;
```
An arbitrary texture can be "pasted" on to the plane and positioned with respect to the eye. This sceneEye requires several parameters:
```
myScene = sceneEye('texturedPlane',...
                   'planeDistance',[distance(mm)],...
                   'planeSize',[width(mm) height(mm)],...
                   'planeTexture',[textureFilepath(xxx.exr)]);
```
See [t_planarImage.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/sceneEyeTutorials/t_planarImage.m) for more information. 

* **slantedBar**, a black plane and a white plane placed rotated in order to created a slanted bar. This scene is useful for measuring image quality using the ISO12233. Like the texturedPlane scene, this one must also be called with a distance parameter:
```
myScene = sceneEye('slantedBar','planeDistance',[distance(mm)])
```
See [t_slantedBarMTF.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/sceneEyeTutorials/t_slantedBarMTF.m) for more information. 

## Rendering speed

Physically accurate ray-tracing speed depends on

1. The number and speed of the CPU cores in your machine
2. The size of your rendered image (`resolution`)
3. The parameters you set for the render quality (`numRays`, `numBounces`). 

It is not a GPU limited system.

We recommend rendering small images with a low number of rays before rendering your final image. Rendering the examples shown here take a less than a minute. A high quality image can take hours.

We are always looking for ways to speed up rendering; but, our primary focus is simulating realistic retinal images. As a result, we are not pursuing rendering engines that achieve a nice looking picture that is not physically accurate.  Instead, we are working on tools that render many images in parallel on Google Cloud.  This speeds up rendering small video sequences, stereo images, or images from camera arrays.

## PBRT-V2-Spectral Docker
This is the source code for our [modified version of PBRT, pbrt-v2-spectral](https://github.com/scienstanford/pbrt-v2-spectral). This code is compiled in the docker container and contains the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done through refraction of rays as they travel through each surface and medium and the Navarro model of the human eye.  The docker commands that build the container for [pbrt-v2-spectral are here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 

The implementation for the Navarro eye required both spherical and biconic surfaces.

## History
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, focusing on integrating [Physically Based Rendering](http://www.pbrt.org/) into the toolbox that could serve as quantitative three-dimensional scenes to serve as input to is now [ISETCAM](https://github.com/imageval/isetcam/wiki). 

The RenderToolbox4 toolbox has additional capabilities that support 3D model generation; the pbrt2ISET toolbox is a restricted, and therefore simpler, effort in the same direction.