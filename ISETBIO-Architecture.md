ISETBIO is organized conceptually in terms of several critical components of biological vision.  For example, representations encapsulate the quantitative properties of the input scene, the physiological optics, the photoreceptor absorptions, and so forth. These elements are implemented as either a Matlab structure (with corresponding set/get/create/plot routines) or as a Matlab class.  Computations are implemented as transformations between these data objects.

The **scene** data structure describes the scene radiance (photons).  In the simplest case, the scene is a lambertian spectral radiance field originating from a single plane.  In more complex calculations, the scene includes depth information.  We are developing methods to represent even the angle of the rays emitted from each point and incident at the front of the lens (light fields).

The **optics** includes information about the cornea, lens and pupil that enable calculations about depth-of-field and light field (plenoptic function). Using the scene and optics, we compute the spectral irradiance image at the cone photoreceptors. There are several computational models that implement the transformation: diffraction limited, shift invariant, and wavefront aberrations. 

The **photoreceptor mosaic** is represented as well, and the properties of the cone mosaic can be controlled.  It is possible to create models of dichromacy and anomalous trichromacy. The cone absorption calculations account for information about the macular pigment and photopigment optical density. A function combines the spectral irradiance image arriving at the retina with the specification of the cone mosaic and computes a spatial array of cone absorptions. 

As noted above, important biological factors, such as lens pigment and macular pigment, are included in the calculations. These too are implemented as data structures. Eye movements are simulated and the photon absorptions can be modeled for the cone (and rod) mosaics. We are implementing models of the spatiotemporal array of cone voltages.

The **bipolar cells** and **retinal ganglion cells** pool the photocurrent signal from the cone mosaic. We provide a novel model of the RGC firing, as the input to the ganglion cell layer has already undergone substantial processing. The biophysical model of the cone outer segment current incorporates nonlinearities observed in the temporal response, while bipolar cells allow the effects of nonlinear spatial subunits to be incorporated. The parameters of the RGC mosaics can be pulled directly from experimental fits, or can be adapted based on the choice of eccentricity of the simulated retinal patch. The spiking output of the RGCs incorporates the models of optics, cone isomerizations, bipolar rectification and the linear spatial filtering, post-spike refractory period and recursive filters of the coupled GLM model.

There is also a model of a **visual display** and calibration data about various displays. The display and data are included to assist in simulations relating to visual psychophysics and physiology.

Finally, there are routines to perform **computational observer** calculations (using support vector machines and other classifiers) that assess how much information is present in the simulated biological signals.

#####[Architecture vision](ISETBIO Architecture Vision) - Where we might go in the near term
#####[Object documentation, 2014-15](ISETBIO Internals) - An initial stab at data structure documentation
