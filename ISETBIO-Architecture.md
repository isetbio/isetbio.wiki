ISETBIO is organized conceptually in terms of the critical data structures that encode and process the visual image.  These structures capture of quantitative properties of the scene, the optics, the photoreceptors, and so forth. Each structure is implemented as either a structure with corresponding set/get/create/plot routines, or as a class.  Computations are implemented with respect to these data structures.

For example, the scene data structure describes the scene radiance (photons).  In the simplest case, the scene is simply a lambertian radiance field originating from a single plane.  The scene structure is general enough to include depth information.  The entire package is being extended to compute depth-of-field and the light field (plenoptic function).

The optical image represents the irradiance distribution at the cone photoreceptors. There are several computational models that implement the transformation: diffraction limited, shift invariant, and wavefront aberrations. Lens pigment density is included in the calculation. The current implementation of the optics of the human eye include models based on measured wavefront aberrations and a computation defined by Marimont and Wandell. We expect to incorporate the Gullstrand eye model.

The irradiance is transformed into a spatial array of cone absorptions.  The cone mosaic properties can be controlled to create models of dichromacy and anomalous trichromacy. The cone absorption calculations account for information about the macular pigment and photopigment optical density. 

Eye movements are simulated, and the photon absorptions can be modeled for the cone (and rod) mosaics. We are implementing models of the dynamic voltage responses.

There is also a model of a visual display and calibration data about various displays. The display and data are included to assist in simulations relating to visual psychophysics.

Finally, there are routines to perform computational observer calculations that assess how much information is present in the simulated biological signals.

#####[Architecture vision](ISETBIO Architecture Vision) - Where we might go in the near term
#####[Object documentation, 2014-15](ISETBIO Internals) - Initial stab at documentation
