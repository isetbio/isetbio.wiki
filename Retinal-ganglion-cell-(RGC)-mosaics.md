To extend the functionality of ISETBio beyond the representation provided by the cone mosaic, we are building image-computable models of RGC mosaics. These mosaics are generated using a novel computational framework which
synthesizes continuously-varying receptive fields (RFs) by integrating published anatomical, physiological, and optical quality measurements, all of which are available as a function of eccentricity. This approach allows us to synthesize mosaics of RGCs across the retina, from the fovea out to 30 degrees along the four principal meridians, whose visual and retinal space referred properties are constrained by multiple data sources. The developed RGC models are designed so as to separate the impact of the optics and the encoding by the cones from that of post-receptoral retinal circuitry.

Currently, only ON-center midget RGC mosaic models are implemented, but we plan to extend to more types of RGC mosaics soon. 
***

## Midget RGC (mRGC) mosaics

The first RGC mosaic we modeled is that of the linear spatiochromatic receptive field (RF) of ON-center midget RGCs. The synthetic mRGC RFs spatially pool signals from the cone mosaic directly, within their center and surround mechanisms which are derived by integrating (a) anatomical data, specifically the eccentricity varying density of cones and mRGC RFs across the retina, (b) physiological data, specifically, in-vitro characterizations of RF center overlap in the periphery, and in-vivo characterizations of the spatial transfer function of mRGCs across eccentricity, and (c) physiological optics data, specifically, wavefront-aberration derived polychromatic optical point spread functions, which also vary across eccentricity. The derived mRGC RF model is a useful approximation for mRGC responses to stimuli comprised of modest contrast perturbations around a background. Additional aspects that shape the responses of midget RGCs, such as the nonlinear effects of phototransduction at the cones, spatial and static nonlinearities, temporal dynamics, and physiologically-calibrated noise are coming.

Here we describe how one can use the developed mRGC mosaic model to:
* compute estimates of responses of the mosaic of ON-center mRGCs using precomputed mRGC mosaics that are synthesized at a range of eccentricities and which are available in ISETBio, and
* synthesize denovo mRGC mosaics at any eccentricity within the central 60 degrees

***
Various mRGC mosaic tutorials can be found in `https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc`.
The following tables provides a brief description of each one.

| Tutorial name      | Description |
| ----------- | ----------- |
| **Basic tutorials using prebaked mRGC mosaics** |
| [t_mRGCMosaicInspect.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicInspect.m) | Ways to visualize properties of a previously generated mRGC mosaic  |
| [t_mRGCMosaicBasicComputation.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicBasicComputation.m) | Perform a simple computation using a previously generated mRGC mosaic  |
| **Advanced tutorials using prebaked mRGC mosaics** |
| [t_mRGCMosaicEnableSurroundSconeInputs.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicEnableSurroundSconeInputs.m) | Enable surround S-cone pooling in select mRGC cells |
| **mRGC mosaic synthesis and validation tutorials** |
| [t_generateMRGCmosaicAtStage2.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_generateMRGCmosaicAtStage2.m) | Synthesize an mRGC mosaic at different phases of connectivity between the cone mosaic and mRGC RF centers of the mRGC mosaic (stage 2)|
| [t_generateMRGCmosaicAtStage3.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_generateMRGCmosaicAtStage3.m) | Synthesize an mRGC mosaic at different phases of connectivity between the cone mosaic and mRGC RF surrounds of the mRGC mosaic(stage 3)|
| [t_mRGCmosaicBasicValidationAgainstCronerAndKaplan.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCmosaicBasicValidationAgainstCronerAndKaplan.m) | How to validate a synthesized mRGC mosaic against the in-vivo macaque data of Croner & Kaplan '95 |

***
## Loading a previously-generated mRGC mosaic
One can see which previously-generated mRGC mosaics are available as follows:

```
   [theAvailableRGCmosaicFileNames, theSubDir] = mRGCMosaic.listPrebakedMosaics('type', 'ONcenterLinear')
```

