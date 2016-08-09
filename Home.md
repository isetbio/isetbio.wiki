
The Image System Engineering Toolbox for Biology (ISETBIO) is a Matlab toolbox designed to faciliate, integrate and document vision science calculations. The tools enable you to compute from the scene radiance, through the optics, and into the front end (retina, and ultimately beyond) of biological visual systems. 

## Documentation

* [Installation](ISETBIO Installation)
* [Getting Started](Getting Started) 
* [Architecture](ISETBIO Architecture) 
* [Tutorial script listings](Tutorials)
* [Validation](ISETBIO Validation) 
* [For Developers](Developer Information) 

There are many specific computations and facts that have been learned by vision scientists and engineers.  Implementing these computations verifiably and sharing the computations (as well as underlying data) can be complex and time consuming.  ISETBIO is our effort to provide implementations of these computations in a convenient and extensible format. We hope that many scientists and engineers will build upon the vision science knowledge captured in this code to develop new biological insights and implement new theoretical ideas. We hope ISETBIO can be a foundation to enable investigators to build the next generation of vision science calculations.  

We further hope that this integrated set of functions will help specialists in different areas work together. Specialists working on one part of the system - say the optics - can contribute code that can be used by people who are expert in a different part of the system - say the retina.  By making the best practices from each of the distinct disciplines within vision science available in a common framework, we believe that all vision scientists will be able to better see The Big Picture. 

The ISETBIO code base is evolving and being checked by different individuals. We are doing our best to write validation tests for all of the components. We have confidence in many of the critical routines, which have been independently implemented and produce the same results. There are other routines that are still being tested.  We have tried to make the differences clear by comments, and we invite you to perform your own tests and to share the results with us.

The current scope of the project begins with specifications of the scene, optics, photoreceptors, retinal encoding, eye movements, and various computational classifiers.  Our ambitions go beyond this scope.  After we get some experience with the current scope, we will decide how much further we can advance the ideas and implementations. 

For more information, see [Tutorials](ISETBIO Tutorials) and [Architecture](ISETBIO Architecture)

## Satellite ISETBIO repositories

* [Brainard Lab Illumination Discrimination Calculations](https://github.com/isetbio/BLIlluminationDiscriminationCalcs)
* [Brainard Lab Hyperspectal Image Computations](https://github.com/isetbio/BLHyperspectralImageComputations)
* [Brainard Figure Code](https://github.com/DavidBrainard/BrainardFigListings/)
* [Brainard/Stockman Book Figure Code](https://github.com/DavidBrainard/ColorBookListings/)
* [Chichilnisky RGC Experiments](https://github.com/isetbio/EJLExperimentalRGC)
* [Wandell Lab Letter Classification](https://github.com/isetbio/WLletterClass)
* [Wandell Lab Vernier Acuity](https://github.com/isetbio/WLVernierAcuity)
* [Winawer Lab Gabor Analyses](https://github.com/isetbio/JWLOrientedGabor)

## Utility repositories

* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox)
* [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox)
* [Jupyter Notebooks](https://github.com/isetbio/jupyter-hub-oauth-isetbio)

## Related links

* [Wandell's Foundations of Vision](http://foundationsofvision.stanford.edu/)
* [Psychophysics Toolbox](http://psychtoolbox.org)
* [RenderToolbox3](http://rendertoolbox.org)
* [Silent Substitution Toolbox](http://silentsubstitutiontoolbox.org)
* [Brainard Lab Toolbox](https://github.com/DavidBrainard/BrainardLabToolbox)