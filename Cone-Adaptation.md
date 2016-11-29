The outerSegment includes methods to convert the cone absorptions into cone photocurrent.  The methods implemented in the  osBioPhys subclass of outerSegment are based on [a model developed by the Rieke Lab](http://isetbio.org/cones/adaptation%20model%20-%20rieke.pdf) for primate cones.

## Model Architecture
The model is defined by a set of differential equations that capture different stages in the photoreceptor signal cascade.
<p align="center"><img src="http://isetbio.github.io/isetbio/cones/differential%20equations.png"> </p>

The detailed explanation for each equation and the default values for the parameters can be found [in the main citation](http://isetbio.github.io/isetbio/cones/adaptation%20model%20-%20rieke.pdf).

### ISETBIO implementation

The implementation uses three main functions

    osAdaptSteadyState - Estimates the steady-state current level given the background absorption rate
    osAdaptTemporal    - Calculate time varying current response from photon rate and initial state
    osAddNoise         - Add noise to the current, based on Rieke noise estimation

These functions are implemented as part of the @osBioPhys subclass of the outerSegment class.

The osAdaptSteadyState function computes response for a steady inputs stimulus. This function returns all intermediate state (PDE, cGMP, etc.) together with the adapted outer segment membrane currents. The osAdaptTemporal function computes the temporal response for a time varying absorption rate by iteratively updates the discretized differential equations (numerical solution).  osAddNoise does what its name suggests.

### Properties

The scripts v_os* illustrate and test various properties of the photocurrent calculation.

The parameters for the periphery and fovea appear to differ (see t_osLinearize).

### Old text to remove

The comparison between ISETBIO implementations and Rieke's original script can be found [here](http://isetbio.github.io/isetbio/cones/v_rieke/v_rieke). 

The disagreement is because derived formula is a little different for current computation. We will resolve this issue by discussing with Fred and compare the results with some real data.

