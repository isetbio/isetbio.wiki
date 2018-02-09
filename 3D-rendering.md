Simulating three-dimensional scenes enables us to learn more about the impact of depth on image encoding and provides us with a way to create stereo images.

One way to create three-dimensional scenes is to use the [pbrt2ISET](https://github.com/RenderToolbox/pbrt2ISET/wiki) toolbox. This toolbox combines with an [eye model](3d-image-formation) that traces rays from the scene through the cornea and lens to create an optical image.  That image is then encoded by the [cone mosaic](Cone mosaic).

Mention the earlier more general code developed in the [RenderToolbox](https://github.com/RenderToolbox/RenderToolbox4).

Update the comments in the main Scenes text, linking to here and those places.  The text there is not adequate now.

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