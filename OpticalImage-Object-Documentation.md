#### Overview
* The OpticalImage object describes the light reaching the sensors, which in the case of biology are photoreceptors.
* We presently work primarily with optical images that specify irradiance arriving at each retinal location, without regard to the angular distribution of the incident light at those locations.  This means that we cannot, for example, model the Stiles-Crawford effect when we compute isomerizations.  This is a reasonable approximation, just one we should be aware we are making.
* The OpticalImage object specifies key properties of the eye as an imaging system, including pupil size, focal length, and a description of the eye's optics.
* Our primary model of the eye's optics is shift-invariant wavelength-dependent blurring by a point spread function.
* We currently compute the OpticalImage object from the Scene object, using oiCompute.
* We currently compute the Sensor object from the OpticalImage object, using sensorCompute or maybe other wrapper functions.
* Key methods for the OpticalImage have names like oiCreate, oiGet, and oiSet.

#### Questions
* How should the OpticalImage object interact with the Optics and WavefrontOptics objects?

#### Action items
* I think we need some sort of type field on the opticalImage structure, so that if we ever deal more carefully with directionality, or ray tracing optics, etc. we can plug and play a bit better.

#### Relevant tutorials/validations
