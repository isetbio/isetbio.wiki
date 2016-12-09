The bipolar class allows the simulation of retinal processing from the cone outer segment current to the retinal ganglion cell spike response. Although we do not yet have a fully validated model of this architecture,
this represents a first attempt at simulating RGC responses from the cone photocurrent. 

In order to achieve this, the bipolar temporal impulse response (IR) is the result of deconvolution of the cone IR from the RGC IR. We call this the cascade model of the RGC response, which is an extension of the original GLM model.

The bipolar object also allows for the simulation of nonlinear subunits within retinal ganglion cell spatial receptive fields.

![](images/cascade_model.png)


Parameter decisions

This page goes into the details of how we chose to implement the default parameters of the bipolar model.  These parameters can be adjusted by the user as thinking evolves.  Our defaults are based on the papers described in the [bipolar reference page](bipolar reference).