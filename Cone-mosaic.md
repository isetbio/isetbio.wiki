
The cone mosaic object converts the optical image irradiance into the cone absorptions and photocurrent.  First, we introduce the critical functions and then we provide more detail below and in links.

The main top-level coneMosaic object commands are

    cmosaic = coneMosaic;   - Create cone mosaic.  Many parameters can be set.
    cmosaic.compute(oi);    - Compute the absorptions from the optical image, oi
    cmosaic.computeCurrent; - Compute the photocurrent using the attached outerSegment model

The coneMosaic class has an interactive window. This window differs from sceneWindow and oiWindow because like all of the newer ISETBIO concepts, the coneMosaic is a class.  Also, there is a growing number of plotting methods.

    cmosaic.window;   - Brings up the interactive window to view absorptions and current
    cmosaic.plot();   - Plotting methods

![cone mosaic](https://github.com/isetbio/isetbio/wiki/images/coneMosaic1.png)   

## Hexagonal cone mosaics

The default cone mosaic object is a rectangular sampling grid.  There is a subclass that produces a hexagonal grid. The hexagonal representation is described on the [Cone Mosaic Hex](Cone Mosaic Hex) page.  The hex mosaic is a subclass of the coneMosaic, so the features described here also apply to the hex mosaic.

## Cone mosaic objects and parameters

The [Cone mosaic parameters](Cone Mosaic parameters) include three different objects that are necessary for computing from the optical image to the pattern of cone absorptions and photocurrent.

    cmosaic.pigment  - Properties of the pigment absorptions
    cmosaic.macular  - Macular pigment properties
    cmosaic.os       - Holds the outer segment model parameters

We discuss these objects and the [Cone mosaic parameters in a separate page](Cone Mosaic parameters) .

## Cone mosaic computing

[Cone mosaic computing](Cone Mosaic Computing)

For experimental calculations, particularly computational observer calculations, there are important functions to simplify stimulus construction and classifier design.  Follow the Cone Mosaic Computation link.
Brief list here:  Eye movement - Single frame and Full frame computation -  Noise - 

## Cone mosaic plotting

[Cone mosaic plotting](Cone Mosaic plotting)

There are also many plotting functions.  Follow the Cone Mosaic Plotting link.
Brief list here.
