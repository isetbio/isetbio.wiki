The hexagonal cone mosaic is a subclass of the coneMosaic.  To create a hexagonal cone mosaic use

    resamplingFactor = 6; varyingDensity = false;
    cmosaic = coneMosaicHex(resamplingFactor, varyingDensity, ...  % Required
                             'name', 'the hex mosaic', ...
                             'size', [32 32], ...
                             'noiseFlag', 0,  ...
                             'spatialDensity', [0 0.6 0.3 0.1]);

The base class routines should generally work the same

    cmosaic.window;
    
![cone hex mosaic](https://github.com/isetbio/isetbio/wiki/images/ConeMosaicHex1.png)   

## The idea

The coneMosaicHex.pattern represents a high resolution sampling pattern in which most elements are null(K) cones.  This oversampling is how we achieve the hexagonal representation. The non-null elements are LMS cones positioned at the nodes of a hex grid. In a coneMosaicHex the patternSampleSize is set to a value that describes the spacing of the high resolution sampling array, not the LMS cone spacing.

## Parameters

## Methods

