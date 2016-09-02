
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

## Cone mosaic objects

The coneMosaic includes three different objects that are necessary for computing from the optical image to the pattern of cone absorptions and photocurrent.  These  are

    cmosaic.pigment  - Specifies the properties of the pigment absorptions including the cone aperture size.  We are worried that there is a height/width in the os and a height/width in the coneMosaic.  Eeek.  Is there a listener?
    cmosaic.macular  - Macular pigment properties
    cmosaic.os       - Holds the outer segment model parameters

## Cone mosaic parameters

The coneMosaic parameters describe data

    cmosaic.absorptions - Time series of cone absorptions
    cmosaic.current

Cone mosaic properties

    cmosaic.height/width
    cmosaic.pattern
    cmosaic.center
    cmosaic.patternSampleSize
    cmosaic.rows/cols
    cmosaic.mosaicSize
    cmosaic.patternSupport
    cmosaic.fov
    cmosaic.coneLocs
    cmosaic.qe
    cmosaic.spatialDensity

Temporal properties

    cmosaic.integrationTime - Is this different from the os.timeStep?
    cmosaic.emPositions     - Eye movement positions

Computational properties

   cmosaic.noiseFlag
   cmosaic.wave - Tied to the pigment.wave by a listener

## Hexagonal sampling

There are additional parameters for the hexagonal sampling grid case.  Link to this page for more detail about the hex mosaic.  A few more brief examples here.  But BRIEF!



