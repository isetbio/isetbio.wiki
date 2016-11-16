This page describes simulating the cone mosaic on a random, hexagonal grid with space-varying density. We are embedding these hexagonal sampling methods within a subclass of the general coneMosaic class.

(The core algorithms for hex analyses were developed by Nicolas Cottaris.)

## Overview

The hexagonal cone mosaic is a subclass of the coneMosaic.  You can invoke the hexagonal representation this way.

    resamplingFactor = 6; varyingDensity = false;
    cMosaicHex = coneMosaicHex(resamplingFactor, varyingDensity, ...  % Required
                             'name', 'the hex mosaic', ...
                             'size', [32 32], ...
                             'noiseFlag', 0,  ...
                             'spatialDensity', [0 0.6 0.3 0.1]);

Andy you can bring up the hexagonal window this way.    

    cMosaicHex.window;
    
![cone hex mosaic](https://github.com/isetbio/isetbio/wiki/images/ConeMosaicHex1.png)   

## The idea

The coneMosaicHex.pattern represents a high resolution sampling pattern in which most elements are null(K) cones.  This oversampling is how we achieve the hexagonal representation. The non-null elements are LMS cones positioned at the nodes of a hex grid. In a coneMosaicHex the patternSampleSize is set to a value that describes the spacing of the high resolution sampling array, not the LMS cone spacing.

## Parameters

## Methods

