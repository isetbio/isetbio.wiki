Simulating three-dimensional scenes enables us to learn more about the impact of depth on image encoding and provides a way to create stereo image pairs.

One way to create three-dimensional scenes is to use the computer graphics methods implemented in the [pbrt2ISET toolbox](https://github.com/RenderToolbox/pbrt2ISET/wiki). This toolbox works with the [eye model](3d-image-formation) methods to trace rays from the scene through a model of the human cornea and lens to create an optical image. That image is then encoded by the [cone mosaic](Cone mosaic).

To learn how to model using 3D images, refer to the [pbrt2iset wiki](https://github.com/RenderToolbox/pbrt2ISET/wiki).

# Scene Library
We have a number of scenes that work specifically with the sceneEye object and can be called when creating a new object:
```
myScene = sceneEye('[scene name]')
```
The available scenes are currently:
* **numbersAtDepth**, 3D numbers placed at different distances from the eye. The value of the number indicates the distance, in millimeters. Each number is scaled in size based on its distance so that together, the numbers appear to be the same size on the retina. 
* **chessSet**, a to-scale chess set with a ruler placed in the middle of the board. The default eye is placed near the edge of the board looking through the chess pieces. 
* **texturedPlane**, a blank plane that is placed perpendicular to the optical axis so that it is facing the eye. An arbitrary texture can be "pasted" on to the plane and the place can be moved away and toward the eye. This scene requires several parameters when called, as shown:
```
myScene = sceneEye('texturedPlane',...
                   'planeDistance',[distance(mm)],...
                   'planeSize',[width(mm) height(mm)],...
                   'planeTexture',[textureFilepath(xxx.exr)]);
```
For an example of this, take a look at [t_planarImage.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/sceneEyeTutorials/t_planarImage.m).

* **slantedBar**, a black plane and a white plane placed rotated in order to created a slanted bar. This scene is primarily used to measure image quality using an algorithm like ISO12233. Like the texturedPlane scene, this one must also be called with a distance, as shown:
```
myScene = sceneEye('slantedBar','planeDistance',[distance(mm)])
```
For an example of this, take a look at [t_slantedBarMTF.m](https://github.com/RenderToolbox/pbrt2ISET/blob/master/sceneEyeTutorials/t_slantedBarMTF.m).

# Rendering speed

Physically accurate ray-tracing is relatively slow and CPU bound. The speed of the rendering depends primarily on:

1. The number of CPU cores in your machine
2. The size of your rendered image (`resolution`)
3. The parameters you set for the render quality (`numRays`, `numBounces`). 

Rendering takes a few minutes for a small image and up to hours for a large, high quality render. We recommend rendering small images with a low number of rays first before rendering your final image. 

Although we are constantly on the look out for ways to speed up the rendering, our primary focus is still on simulating realistic retinal images. We are working on tools that allow you to render many images in parallel on Google Cloud, which may be of interest if you anticipate rendering a large number of images. 

# More Docker Info
We have source code for our [modified version of PBRT, which we call pbrt-v2-spectral](https://github.com/scienstanford/pbrt-v2-spectral). This code is compiled in the docker container and contains the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done primarily through refraction of rays as they travel through each surface and medium and the Navarro model of the human eye.  The docker commands that build the container for [pbrt-v2-spectral are here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 

# History
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, mostly focusing on using [Physically Based Rendering](http://www.pbrt.org/) to create quantitative three-dimensional scenes to serve as input to [ISET](http://www.imageval.com/). 

The RenderToolbox4 repository has many capabilities to support 3D model generation, and the pbrt2ISET repository is a restricted, and therefore simpler, effort in the same direction.