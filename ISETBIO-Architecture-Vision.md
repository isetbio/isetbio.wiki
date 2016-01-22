This page is a work in progress outline of how we might like to rearrange some of our current objects.  Ideally, we will tune up each of the object descriptions so that eventually the code and documentation come to agree, and are something we are happy with.

Our original implementation of objects is in terms of structs and associated methods, but without actually using the support for classes in Matlab.  We are currently exploring using Matlab classes, and for a while things may be mixed between various modes of programming style.  But the basic principle is object oriented, with access to data and computations implemented via methods that act on encapsulated data.

* [Eyeball Object](Eyeball Object Documentation)
    * [Scene Object](Scene Object Documentation)
        * [Display Object](Display Object Documentation)
    * [OpticalImage Object](OpticalImage Object Documentation)
        * [Optics Object](Optics Object Documentation)
        * [WavefrontOptics Object](WavefrontOptics Object Documentation)
        * [StilesCrawfordEffect Object](StilesCrawfordEffect Object Documentation)
    * [Sensor Object](Sensor Object Documentation)
        * [Lens Object](Lens Object Documentation)
        * [Macular Object](Macular Object Documentation)
        * [Cone Object](Cone Object Documentation)
        * [OuterSegment Object](OuterSegment Object Documentation)
    * [Inner retina](Inner retina ganglion cell mosaics)
    * [EyeMovement Object](EyeMovement Object Documentation)