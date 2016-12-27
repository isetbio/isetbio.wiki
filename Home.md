
The Image System Engineering Toolbox for Biology (ISETBIO) is a Matlab toolbox designed to facilitate, integrate and document vision science calculations. The tools enable you to compute from the scene radiance, through the optics, and into the front end (retina, and ultimately beyond) of biological visual systems. 

### Goals

Vision scientists have established many precise computations and facts that characterize critical steps in vision. Implementing these computations can be complex.  ISETBIO is an open-source implementation the includes many such computations.  We aim to provide them in a convenient and extensible format, and we hope ISETBIO enables investigators to build upon the vision science knowledge captured in this code to develop new biological insights and theoretical ideas.

We further hope that ISETBIO will help specialists in different subfields use the knowledge developed by other vision scientists. Specialists working on one part of the system - say optics - can contribute code that can be used by people who are expert in a different part of the system - say the retina.  By placing the knowledge of the vision science fields in a unified computational framework, we believe that all vision scientists will be able to better see The Big Picture. 

### Limitations

This project is based on the idea that computational models that are approximately right and exist are preferable to models that are perfect and do not exist. We hope that our colleagues and students become comfortable with the idea that a specific computation that implements our best current understanding is better than no computation. To support this approach, it is important to specify the domain over which the calculations have been checked and to give some sense of the accuracy of the model over that domain. We try to indicate the stimulus compliance range and precision of computations, as best we can, throughout the code and in the documentation.

The ISETBIO code base is evolving and being checked by different individuals. We do our best to write validation tests for all of the components as well as system tests and regression tests. We have confidence in many of the critical routines, which have been independently implemented and produce the same results. Other routines are still being tested.  We have tried to make the differences clear by comments in the code and on this wiki page. We invite you to perform your own tests and to share the results with us.

### Status

The current project includes specifications of the scene radiance, optics and retinal irradiance, cone mosaic absorptions and photocurrent, retinal encoding, eye movements, and computational classifiers.  The compliance range and precision of the scene and optics and absorptions are most advanced, and our confidence trails off as we dive into the nervous system. This wiki and the code include efforts to be more precise about this. 

Our ambitions go beyond the current implementation.  After we get some experience with the current scope, we will decide how much further we can advance the ideas. 

For more information, see [Tutorials](ISETBIO Tutorials) and [Architecture](ISETBIO Architecture)

## Satellite ISETBIO repositories

* [Brainard Lab Illumination Discrimination Calculations](https://github.com/isetbio/BLIlluminationDiscriminationCalcs)
* [Brainard Lab Hyperspectal Image Computations](https://github.com/isetbio/BLHyperspectralImageComputations)
* [Brainard Figure Code](https://github.com/DavidBrainard/BrainardFigListings/)
* [Brainard/Stockman Book Figure Code](https://github.com/DavidBrainard/ColorBookListings/)
* [Chichilnisky RGC Experiments](https://github.com/isetbio/EJLExperimentalRGC)
* [Predictions of Color Thresholds](https://github.com/isetbio/IBIOColorDetect)
* [Wandell Lab Letter Classification](https://github.com/isetbio/WLletterClass)
* [Wandell Lab Vernier Acuity](https://github.com/isetbio/WLVernierAcuity)
* [Winawer Lab Gabor Analyses](https://github.com/isetbio/JWLOrientedGabor)

## Utility repositories

* [Toolbox Toolbox](https://github.com/toolboxHub/ToolboxToolbox)
* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox)
* [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox)
* [Jupyter Notebooks](https://github.com/isetbio/jupyter-hub-oauth-isetbio)

## Related links

* [Wandell's Foundations of Vision](http://foundationsofvision.stanford.edu/)
* [Psychophysics Toolbox](http://psychtoolbox.org)
* [RenderToolbox4](http://rendertoolbox.org)
* [Silent Substitution Toolbox](http://silentsubstitutiontoolbox.org)
* [Brainard Lab Toolbox](https://github.com/DavidBrainard/BrainardLabToolbox)