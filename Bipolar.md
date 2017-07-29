The @bipolarLayer class contains a collection of objects in the @bipolarMosaic class.  Each mosaic has a method for converting the @coneMosaic photocurrent to linear output of that mosaic.  The mosaics differ in terms of their spatial and temporal parameters, and in terms of whether (or how) they implement rectification of the signals.

There are five pre-defined bipolar mosaic types:  on and off diffuse, on and off midget, and onsbc (on small bistratified cell).  These have different parameters that reflect the general properties of these types of bipolars (larger spatial RF sizes, different cone type contributions).  

The bipolar temporal impulse response (IR) has not been established in the literature.  To set the impulse response we accepted the temporal impulse response of the RGC from the literature, and made the combination of the cone photocurrent and the bipolar IR equal to the measured RGC impulse response. For this reason, the RGC (described elsewhere) impulse response is assigned a delta function.

The bipolar object also allows for the simulation of nonlinear subunits within retinal ganglion cell spatial receptive fields.

![](images/cascade_model.png)


Parameter decisions

This page goes into the details of how we chose to implement the default parameters of the bipolar model.  These parameters can be adjusted by the user as thinking evolves.  Our defaults are based on the papers described in the [bipolar reference page](bipolar reference).