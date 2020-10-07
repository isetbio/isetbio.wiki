<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/isetbioIcon.png" width="576" height="192">
</p>
The Image System Engineering Toolbox for Biology (ISETBio) supports vision science calculations. The Matlab software enables you to create spectral radiance scenes and use these scenes as input to estimate the effects of human optics, eye movements, cone absorptions and photocurrent, and retinal cell properties. We hope to expand the software to model visual responses in thalamus and cortex. In addition to this wiki, we have recorded some [videos](https://github.com/isetbio/isetbio/wiki/ISETBio-Videos) that introduce various aspects of ISETBio, and also that introduce basic vision science concepts.

[videos](https://github.com/isetbio/isetbio/wiki/ISETBio-Videos)

### Goals

#### Making computations accessible
Vision scientists have discovered many facts and developed many precise computations that characterize critical steps in vision. Some of these computations are complex and require access to numerical tables (e.g., color-matching, optical wavefront aberrations).  ISETBIO provides many computations and the necessary numerical data to perform these calculations.  We aim to provide the information in a convenient and extensible format so that investigators can both use and extend vision science. We hope this code helps to develop new biological insights and theoretical ideas.

#### Communicating across fields
We further hope that ISETBIO will be a computational framework that helps specialists in different branches of vision science and engineering explain and share their work. Specialists working on one part of the system - say optics - can contribute code that can be used by people who are expert in a different part of the system - say the retina.  By placing the knowledge of the vision science fields in a unified software framework, we believe that vision scientists will be able to better see the big picture
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/bigPicture.jpg" width="192" height="192"> 
</p>

### Limitations
This project is based on the idea that computational models that are approximately right and exist are preferable to models that are perfect and do not exist. We hope that our colleagues and students accept that a specific computation that implements our best current understanding is better than no computation. To support this approach, it is important to specify the domain over which the calculations have been checked and to give some sense of the accuracy of the model over that domain. We try to indicate the stimulus compliance range and precision of computations, as best we can, throughout the code and in the documentation.  If we identify a problem, we try to [follow this advice.](https://youtu.be/yo3uxqwTxk0)

The ISETBIO code base is evolving and being checked by different individuals. We do our best to write validation tests for each of the components as well as system tests and regression tests. We have confidence in many of the critical routines, which have been independently implemented and produce the same results. Other routines are still being tested.  We have tried to make the differences clear by comments in the code and on this wiki. We invite you to perform your own tests and to share the results with us.

### Status
This project includes specifications of the scene radiance, optics and retinal irradiance, cone mosaic absorptions and photocurrent, retinal encoding, eye movements, and computational classifiers.  The compliance range and precision of the scene and optics and absorptions are the most advanced, and our confidence declines as we dive deeper into the nervous system. 

Our ambitions go beyond the current coverage. With more experience and feedback, we will decide how much further we can extend the scope of these computations. That's right LGN and V1, we're talking about you.

### Citation
If you use ISETBio, please cite it using the following recent publication:
- Nicolas P. Cottaris, Haomiao Jiang, Xiaomao Ding, Brian A. Wandell, David H. Brainard; A computational-observer model of spatial contrast sensitivity: Effects of wave-front-based optics, cone-mosaic structure, and inference engine. Journal of Vision 2019;19(4):8. doi: 10.1167/19.4.8.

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
* [PBRT and ISETBIO](https://github.com/RenderToolbox/pbrt2ISET/wiki)

## Related links

* [Wandell's Foundations of Vision](http://foundationsofvision.stanford.edu/)
* [Psychophysics Toolbox](http://psychtoolbox.org)
* [RenderToolbox4](http://rendertoolbox.org)
* [Silent Substitution Toolbox](http://silentsubstitutiontoolbox.org)
* [Brainard Lab Toolbox](https://github.com/DavidBrainard/BrainardLabToolbox)