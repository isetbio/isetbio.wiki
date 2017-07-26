The [@outerSegment class](Outer segment) includes methods that convert cone absorptions (R*) to photocurrent (pA).  The method main method is implemented in the  @osBioPhys subclass of @outerSegment, and it is [a model developed by the Rieke Lab](http://isetbio.org/cones/adaptation%20model%20-%20rieke.pdf) for primate cones.

In addition to characterizing the dynamics of the response, the method models light adaptation present at the level of the photoreceptors. Hence, some references to this model in our documents also refer to it as a 'Cone adaptation' model.

Finally, this model is used by the @osLinear class, as well.  That class is implemented for conditions in which the background is relatively steady and stimuli are modest perturbations around the background (many psychophysical and physiological experiments have this character).  We derive the linear impulse response functions that convert absorptions to photocurrent on the steady background by a quick computation using this model.  That is why the @osLinear model varies with the background level.

## Model Architecture
The Rieke lab model is defined by a set of differential equations that capture different stages in the photoreceptor signal cascade.
<p align="center"><img src="http://isetbio.github.io/isetbio/cones/differential%20equations.png"> </p>

The detailed explanation for each equation and the default values for the parameters can be found [in the main citation](http://isetbio.github.io/isetbio/cones/adaptation%20model%20-%20rieke.pdf).

### ISETBIO implementation

The implementation uses three main functions

    osAdaptSteadyState - Estimate steady-state current from background absorption rate
    osAdaptTemporal    - Calculate time varying current from time varying absorption
    osAddNoise         - Add noise to the current

These functions are implemented as part of the @osBioPhys subclass of the outerSegment class.
* [osAdaptSteadyState](https://github.com/isetbio/isetbio/blob/af50f8b79dc856a39314d3d8f48cec795fb22804/isettools/outersegment/%40osBioPhys/osAdaptSteadyState.m) computes response for a steady inputs stimulus. This function returns all intermediate state (PDE, cGMP, etc.) values together with the adapted outer segment membrane currents.
* [osAdaptTemporal](https://github.com/isetbio/isetbio/blob/9d4f9ce53857fff07d00fca94c0278fb5b6b6457/isettools/outersegment/%40osBioPhys/osAdaptTemporal.m) computes the temporal response for a time varying absorption rate by iteratively updates the discretized differential equations (numerical solution).  
* [osAddNoise](https://github.com/isetbio/isetbio/blob/af50f8b79dc856a39314d3d8f48cec795fb22804/isettools/outersegment/util/osAddNoise.m) does what its name suggests.

### Exploring the model

The script v_cmCurrentImpulse and several v_os* scripts illustrate and test properties of the photocurrent calculation.

The model parameters for the periphery and fovea differ (see t_osLinearize).  Responses in the periphery are a bit faster, according to the data and hence the model parameters.

### Old text to remove

The comparison between ISETBIO implementations and Rieke's original script can be found [here](http://isetbio.github.io/isetbio/cones/v_rieke/v_rieke). 

The disagreement is because derived formula is a little different for current computation. We will resolve this issue by discussing with Fred and compare the results with some real data.

