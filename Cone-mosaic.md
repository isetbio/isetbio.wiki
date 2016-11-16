
The cone mosaic object converts the optical image irradiance into the cone absorptions and photocurrent.  We introduce the critical functions here at the beginning and provide more detail below.

We create a cone mosaic object using the command

    cmosaic = coneMosaic;

Like the scene and optics structures, the coneMosaic class has its own window.  This is a little different because lilke many of the newer ISETBIO concepts, the coneMosaic is a class.  We visualize the cone mosaic this way

    cmosaic.window;

![cone mosaic](https://github.com/isetbio/isetbio/wiki/images/coneMosaic1.png)   

The default cone mosaic object is a rectangular sampling grid.  There is a subclass that produces a hexagonal grid

    cmosaicH = coneMosaicHex;

The hexagonal representation is described on the [Cone Mosaic Hex](Cone Mosaic Hex) page.  The hex mosaic is a subclass of the coneMosaic, so the features described here also apply to the hex mosaic.

We compute the responses in the cone mosaic using

    cmosaic.compute(oi);

There is a window that enables you to visualize many of the cone mosaic properties

    cmosaic.window;

## Objects in the cone mosaic

The coneMosaic includes three different objects that are necessary for computing from the optical image to the pattern of cone absorptions and photocurrent.  These  are

    cmosaic.pigment  - Properties of the pigment absorptions
    cmosaic.macular  - Macular pigment properties
    cmosaic.os       - Holds the outer segment model parameters

## Settable parameters

In addition to attaching the objects, you can set these parameters of the mosaic

    cmosaic.center  - (x,y) center position of mosaic (meters)
    cmosaic.pattern - Spatial pattern of K-LMS cones in the mosaic, where K means empty
    cmosaic.patternSampleSize - For rectangular grids the same as the cone cross-section in pigment (width/height). In a rect mosaic (instantiated via coneMosaic), obj.pattern is the actual pattern of the cones in the mosaic. Therefore the elements of obj.pattern are separated by a distance equal to the inter-cone separation. In a hex mosaic (instantiated via coneMosaicHex), obj.pattern represents the pattern of a high resolution sampling array, in which most elements are null(K) cones. The non-null elements are LMS cones positioned at the nodes of a hex grid. Therefore, in a coneMosaicHex, the patternSampleSize is set (by the coneMosaicHex class) to a value that corresponds not to actual LMS cone spacing, but to the spacing of the high resolution sampling array. 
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

## Cone mosaic computing

For experimental calculations, particularly computational observer calculations, there are important functions to simplify stimulus construction and classifier design.  Follow the Cone Mosaic Computation link.
Brief list here:  Eye movement - Single frame and Full frame computation -  Noise - 

## Cone mosaic plotting

There are also many plotting functions.  Follow the Cone Mosaic Plotting link.
Brief list here.
