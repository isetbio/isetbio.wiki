
The cone mosaic object converts the optical image irradiance into the cone absorptions and photocurrent.  We introduce the critical functions here at the beginning and provide more detail below.

We create a cone mosaic object using the command

    cmosaic = coneMosaic;

The default cone mosaic object is a rectangular sampling grid.  There is a subclass that produces a hexagonal grid

    cmosaicH = coneMosaicHex;

which is described more fully in its own separate page.  The hex mosaic is a subclass of the coneMosaic, so these features are applicable to the hex mosaic.

We compute the responses in the cone mosaic using

    cmosaic.compute(oi);

There is a window that enables you to visualize many of the cone mosaic properties

    cmosaic.window;

## Objects in the cone mosaic

The coneMosaic includes three different objects that are necessary for computing from the optical image to the pattern of cone absorptions and photocurrent.  These  are

    cmosaic.pigment  - Specifies the properties of the pigment absorptions including the cone aperture size.  We are worried that there is a height/width in the os and a height/width in the coneMosaic.  Eeek.  Is there a listener?
    cmosaic.macular  - Macular pigment properties
    cmosaic.os       - Holds the outer segment model parameters

## Settable cone mosaic parameters

In addition to attaching the objects, you can set these parameters of the mosaic

    cmosaic.center  - (x,y) center position of mosaic (meters)
    cmosaic.pattern - Pattern of K-LMS cones in the mosaic, where K means empty
    cmosaic.integrationTime - Is this different from the os.timeStep?
    cmosaic.patternSampleSize - For rectangular grids this is the same as the pigment width/height.
    cmosaic.emPositions  - Eye movement positions
    cmosaic.noiseFlag    - if true, include photon noise.
    cmosaic.hdl  - The window handle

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

## Hexagonal sampling

There are additional parameters for the hexagonal sampling grid case.  Link to this page for more detail about the hex mosaic.  A few more brief examples here.  But BRIEF!



