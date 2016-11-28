## Cone mosaic objects

## Cone mosaic parameters

In addition to attaching the objects, you can set these parameters of the mosaic

    cmosaic.center  - (x,y) center position of mosaic (meters)
    cmosaic.pattern - Spatial pattern of K-LMS cones in the mosaic, where K means empty
    cmosaic.patternSampleSize - For rect grids the pigment object cross-section (width/height). 
    cmosaic.patternSampleSize - For hex grids, see the Cone Mosaic Hex page
    cmosaic.integrationTime   - The time step for the cone absorptions
    cmosaic.emPositions  - Eye movement positions at os.timeStep
    cmosaic.noiseFlag    - if true, include photon noise.
    cmosaic.hdl          - The window handle

A number of parameters are derived and displayed when you print the coneMosaic object. These parameters are derived from the os, pigment, and macular objects

    cmosaic.height/width - The size of the mosaic (meters)
    cmosaic.rows/cols    - 
    cmosaic.mosaicSize   -
    cmosaic.patternSupport
    cmosaic.fov
    cmosaic.coneLocs
    cmosaic.qe
    cmosaic.spatialDensity

Computed variables

    cmosaic.absorptions - Time series of cone absorptions
    cmosaic.current     - Time series of the photocurrent

### Note on the patternSampleSize variable

For a rectangular cone mosaic (coneMosaic) the coneMosaic.pattern is a matrix describing the spatial arrangement of the cone types.The elements of coneMosaic.pattern are separated by a distance equal to the inter-cone separation and that is represented in the pigment variable.  The idea is slightly differently for the hex mosaic.  See the discussion in the [Cone Mosaic Hex](Cone Mosaic Hex).