ISETBIO is written around several data structures.  Each is implemented using set/get/create syntax.  Major computations (e.g. radiance to irradiance; irradiance to isomerizations) are implemented using these data structures.

The scene data structure describes the scene radiance (photons).  It is set up to permit depth encoding, though nearly all of the current examples are based on a radiance field originating from a single plane.

The optical image represents the irradiance distribution at the sensor, after the radiance has passed through the optics.  There are several computational models that implement the transformation: diffraction limited, shift invariant, and ray trace (shift variant). You can choose the one you want to use depending on the level of information you have about the optics.  There is an implementation of the optics for the human eye, based on work from Marimont and Wandell.  

The sensor transforms the irradiance into a spatial array of cone absorptions. The sensor pixels and spectral quantum efficiency can be set to model the human cones at various eccentricities and with various types of inert pigments (macular pigment, lens density, optical density).  The sensor simulates the photon absorptions in the cone (and rod) mosaics.

For more information, see [ISETBIO Tutorials](TutorialsOverview).

