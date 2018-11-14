Simulating three-dimensional scenes enables us to learn more about the impact of depth on image encoding.  Further, it provides a way to create stereo image pairs for understanding binocular vision.

The [scene eye model](3d-image-formation) uses the iset3d methods to trace rays through a model of the human optics optical image, extending the basic _scene_ and _oi_ methods. The sceneEye class contains the parameters necessary to use [iset3d](https://github.com/isetcam/iset3d/wiki) to render a 3D scene spectral radiance through a lens model of the human eye and produce a retinal spectral irradiance (optical image). That spectral irradiance image is in a format to compute the [cone mosaic absorptions](Cone mosaic).

## 3D Scenes  

**WARNING: The following section may be outdated. Hopefully it will be updated in the upcoming days.**

The ISETBIO repository includes a small number of scenes that are useful for testing the sceneEye object. A couple of these scenes require you to have [RemoteDataToolbox](https://github.com/isetbio/RemoteDataToolbox) installed. Several scene parameters, such as the size and distances of planes, lighting, or textures can be changed by calling the scenes with different inputs. 

* **numbersAtDepth**, 3D numbers placed at different distances from the eye. The value of the number indicates the distance, in millimeters.  
* **chessSet**, a to-scale chess set with a ruler placed in the middle of the board. The default eye is placed near the edge of the board looking through the chess pieces. 
* **texturedPlane**, a blank plane that is placed perpendicular to the optical axis so that it is facing the eye. Any arbitrary texture such as PNG image can be placed on the plane. 
* **slantedBar**, a square plane (1x1 m) that is split in half diagonally. The bottom left half is white while the top right half is black.

### Numbers at Depth

This example creates a sceneEye object and then invokes the render method to produce the optical image structure.
```
if ~piDockerExists, piDockerConfig; end   % Make sure docker is installed on your path
myScene = sceneEye('numbersAtDepth');
myOI    = myScene.render;
ieAddObject(myOI); oiWindow;
```

### Textured plane

An arbitrary texture can be "pasted" on to the plane and positioned with respect to the eye. This sceneEye requires several parameters:
```
myScene = sceneEye('texturedPlane',...
                   'planeDistance',[distance(m)],...
                   'planeSize',[width(m) height(m)],...
                   'planeTexture',[textureFilepath(xxx.exr)]);
```
See [t_planarImage.m](https://github.com/ISET/iset3d/blob/master/tutorials/sceneEye/t_planarImage.m) for more information. 

### Slanted bar

* **slantedBar**, a black plane and a white plane placed rotated in order to created a slanted bar. This scene is useful for measuring image quality using the ISO12233. Like the texturedPlane scene, this one must also be called with a distance parameter:
```
myScene = sceneEye('slantedBar','planeDistance',[distance(m)])
```
See [t_slantedBarMTF.m](https://github.com/ISET/iset3d/blob/master/tutorials/sceneEye/t_slantedBarMTF.m) for more information. 


## PBRT-V3-Spectral Docker
The critical rendering and optics calculations are within the source code [pbrt-v3-spectral](https://github.com/scienstanford/pbrt-v3-spectral), our modification of PBRT. This code is compiled in the docker container and contains the ray-tracing code that reads in parameters of the human eye and traces through them. The tracing is done through refraction of rays as they travel through each surface and medium and the Navarro model of the human eye.  The docker commands that build the container for [pbrt-v3-spectral are here](https://github.com/vistalab/docker/blob/master/utils/pbrt/Dockerfile). 

The implementation for the Navarro eye required both spherical and biconic surfaces.

## Rendering speed

Physically accurate ray-tracing speed depends on

1. The number and speed of the CPU cores in your machine
2. The size of your rendered image (`resolution`)
3. The parameters you set for the render quality (`numRays`, `numBounces`). 

It is not a GPU limited system.

We recommend rendering small images with a low number of rays before rendering your final image. Rendering the examples shown here take a less than a minute. A high quality image can take hours.

We are always looking for ways to speed up rendering; but, our primary focus is simulating realistic retinal images. As a result, we are not pursuing rendering engines that achieve a nice looking picture that is not physically accurate.  Instead, we are working on tools that render many images in parallel on Google Cloud.  This speeds up rendering small video sequences, stereo images, or images from camera arrays.

## Rendering with Google Cloud
In order to speed up rendering, we have set up our tools to work with Google Cloud. The toolbox we have written that handles this interface is called [isetcloud](https://github.com/ISET/isetcloud). When rendering on the cloud, we setup the sceneEye object identically to normal rendering. However, instead of calling the `render()` command, we instead call the function `sendToCloud` with the sceneEye object and a gcloud object from isetcloud. We then call the render command from the gcloud object. Once the rendering has finished, we call `downloadFromCloud` to pull the rendered images from the cloud. This process requires more steps than our normal rendering procedure; you can find example scripts to refer to here (xxx).

## History
Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, focusing on integrating [Physically Based Rendering](http://www.pbrt.org/) into the toolbox that could serve as quantitative three-dimensional scenes to serve as input to is now [ISETCAM](https://github.com/imageval/isetcam/wiki). 

The RenderToolbox4 toolbox has additional capabilities that support 3D model generation; the pbrt2ISET toolbox is a restricted, and therefore simpler, effort in the same direction.