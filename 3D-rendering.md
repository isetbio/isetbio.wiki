* Installing docker, accessing the PBRT docker containers

***


Simulations benefit from the ability to have very realistic descriptions of the scene (spectral radiance).  In the early days of simulation, many people were satisfied with RGB files as approximations.  Adding spectral information was a step forward (e.g., ISET).  Adding three-dimensional information and plenoptic functions (also known as light fields) is another step forward.

Starting with the [RenderToolbox project](https://github.com/RenderToolbox/RenderToolbox4/wiki), the Brainard Lab began using computer graphics to create controlled and yet realistic input for both psychophysical experiments and for simulation.  The Wandell Lab joined this effort, mostly focusing on using [Physically Based Rendering](http://www.pbrt.org/) to create quantitative three-dimensional scenes to serve as input to [ISET](http://www.imageval.com/). 

The RenderToolbox4 repository has many capabilities to support 3D model generation, and the pbrt2iset repository is a restricted, and therefore simpler, effort in the same direction.

sceneEye model description

Overview of the issues, as well as the code.


