
The Image System Engineering Toolbox for Biology (ISETBIO) is a Matlab toolbox designed to faciliate, integrate and document vision science calculations. The tools enable you to compute from the scene radiance, through the optics, and into the front end (retina, and ultimately beyond) of biological visual systems. 

### Goals

Vision scientists have established many precise computations and facts that characterize critical steps in vision. Implementing these computations can be complex.  ISETBIO is an open-source implementation the includes many of these computations.  We aim to provide them in a convenient and extensible format, and we hope ISETBIO enables investigators to build upon the vision science knowledge captured in this code to develop new biological insights and theoretical ideas.

We further hope that ISETBIO will help specialists in different subfields use the knowledge developed by other vision science. Specialists working on one part of the system - say optics - can contribute code that can be used by people who are expert in a different part of the system - say the retina.  By placing the knowledge of the vision science fields in a unified computational framework, we believe that all vision scientists will be able to better see The Big Picture. 

### Status
The ISETBIO code base is evolving and being checked by different individuals. We do our best to write validation tests for all of the components. We have confidence in many of the critical routines, which have been independently implemented and produce the same results. Other routines are still being tested.  We have tried to make the differences clear by comments, and we invite you to perform your own tests and to share the results with us.

We find that not everyone is comfortable with the idea that a calculation that implements our best current understanding can be useful, even if the calculation only applies over a limited stimulus domain and has known imperfections. This project is based on the idea that computational models that are approximately right and exist are preferable to models that are perfect and do not exist. To acknowledge these limitations, we try to specify the domain over which we think the calculations apply and to give some sense of the accuracy of the model over that domain.

The current scope of the project begins with specifications of the scene radiance, optics and retinal irradiance, cone mosaic absorptions and photocurrernt, retinal encoding, eye movements, and computational classifiers.  Our ambitions go beyond this.  After we get some experience with the current scope, we will decide how much further we can advance the ideas and implementations. 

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