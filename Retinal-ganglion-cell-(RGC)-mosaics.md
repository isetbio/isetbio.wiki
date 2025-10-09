To extend the functionality of ISETBio beyond the representation provided by the cone mosaic, we are building models of eccentricity-varying RGC mosaics. To synthesize RGC mosaics, we deploy a novel computational framework which
synthesizes continuously-varying receptive fields (RFs) by integrating published anatomical, physiological, and optical quality measurements conducted as a function of eccentricity. This allows us to synthesize mosaics of RGCs across the retina, from the fovea out to 30 degrees along the four principal meridians, whose visual and retinal space referred properties are constrained by multiple data sources. These RGC models are designed so as to separate the impact of the optics and the encoding by the cones from that of post-receptoral retinal circuitry.

Currently, only ON-center midget RGC mosaic models are implemented. 
***

## midget RGC (mRGC) mosaics

The first RGC mosaic we modeled is that of ON-center midget RGCs. The current mRGC mosaic model is a linear spatial pooling model, in which signals from the cone mosaic are pooled directly by the RF center and surround mechanisms of cells in the mRGC mosaic. This model is a useful approximation for stimuli comprised of modest contrast perturbations around a background. Additional aspects that shape the responses of midget RGCs, such as the nonlinear effects of phototransduction at the cones, spatial and static nonlinearities, temporal dynamics, and physiologically-calibrated noise are coming soon.

Here we describe how one can:
* use previously synthesized mRGC mosaics to compute stimulus responses at the level of ON-center mRGCs, and
* synthesize mRGC mosaic models from scratch

Tutorial code relevant to these tasks is available in a collection of scripts, located in `https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc`.


| tutorial      | Description |
| ----------- | ----------- |
| [t_mRGCMosaicInspect.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicInspect.m) | Ways to visualize properties of a previously generated mRGC mosaic  |
| [t_mRGCMosaicBasicComputation.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicBasicComputation.m) | Perform a simple computation using a previously generated mRGC mosaic  |
| [t_generateMRGCmosaicAtStage2.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_generateMRGCmosaicAtStage2.m) | Synthesize an mRGC mosaic at different phases of connectivity between the cone mosaic and mRGC RF centers of the mRGC mosaic (stage 2)|
| [t_generateMRGCmosaicAtStage3.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_generateMRGCmosaicAtStage3.m) | Synthesize an mRGC mosaic at different phases of connectivity between the cone mosaic and mRGC RF surrounds of the mRGC mosaic(stage 3)|
| [t_mRGCmosaicBasicValidationAgainstCronerAndKaplan.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCmosaicBasicValidationAgainstCronerAndKaplan.m) | How to validate a synthesized mRGC mosaic against the in-vivo macaque data of Croner & Kaplan '95 |

### Loading a previously-generated mRGC mosaic
One can see which previously-generated mRGC mosaics are available as follows:

```
   [theAvailableRGCmosaicFileNames, theSubDir] = mRGCMosaic.listPrebakedMosaics('type', 'ONcenterLinear')
```

