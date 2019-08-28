ISETBIO is organized conceptually in terms of several critical components of biological vision.  For example, representations encapsulate the quantitative properties of the input scene, the physiological optics, the photoreceptor absorptions, and so forth. These elements are implemented as either a Matlab structure (with corresponding set/get/create/plot routines; this is how we started) or as a Matlab class (this is how we're doing new code). Computations are implemented as transformations between these objects.

### Scene
The **scene** structure describes the scene radiance (photons).  In the simplest case, the scene is a Lambertian spectral radiance field originating from a single plane.  In more complex calculations, the scene includes depth information.  We are developing methods to represent even the angle of the rays emitted from each point and incident at the front of the lens (light fields). There is also a model of a visual **display** and calibration data about various displays. The display structures and data assist in simulations relating to visual psychophysics and physiology.

### Optics
The **optics** includes information about the cornea, lens and pupil that enable calculations about depth-of-field and light field (plenoptic function). Using the scene and optics, we compute the spectral irradiance image at the cone photoreceptors. There are several computational models that implement the transformation: diffraction limited, shift invariant, and wavefront aberrations. In the code, we often refer to the the optics as the **oi**, for optical image. The transmittance of the lens is also implemented with the optics, via a **lens** object, so that or modeling of the retinal image properly takes this into account. Optical images are currently stored as structures, and oiSequences are objects.

### Cone mosaic
The **cone mosaic** Matlab object combines the spectral irradiance image arriving at the retina with the specification of the cone mosaic and computes a spatial array of cone absorptions. The cone absorption calculations account for the macular pigment and photopigment optical density. The properties of the individual cones as well as the distribution of cones in the mosaic can be controlled.  For example, it is possible to create models of dichromacy and anomalous trichromacy. It is also possible to set parameters that match the fovea and the periphery. Note that because the lens transmittance is implemented in the optics, the isetbio representation of the cone fundamentals requires combining information held in the optics and information in the come mosaic object itself.

The cone mosaic object implements spatial sampling on a rectangular grid.  This is computationally efficient, but not biologically realistic.  A subclass of the cone mosaic object, the cone mosaic hex object, implements space varying hexagonal sampling, as well as jittered versions of hexagonal sampling.

We note that in addition to the **optics** and **cone mosaic** other critical entities, such as the photopigment, macular pigment, and lens are implemented as Matlab objects. In addition **eye movements** are simulated and managed by a data structure. 

In addition to the pigment absorptions and isomerizations, the **cone outer segment current** is calculated.  There are several models for calculating the current, ranging from simple and fast linear approximations to a more sophisticated biophysical difference-equation-based model.  

### Bipolar
The **bipolar cells** transform the photocurrent signal from the cone mosaic to a continuous bipolar current.  This signal is input to the retinal ganglion cells.  There are two models implemented:  a linear model and a model with nonlinear subunits.

### Retinal ganglion cells
There are several **retinal ganglion cell** models, including linear, LNP, and a coupled-GLM.  These convert the bipolar current into ganglion cell spikes. The parameters of the RGC mosaics can be selected to match different eccentricities and different ganglion cells classes. 

### Computational observer
Finally, there are routines that are used mainly to predict nearly optimal discrimination between different stimulus classes.  For example, we use support vector machines and other classifiers to assess how much information is present in the simulated biological signals at different points in the visual pathway.

#### [Architecture vision](ISETBIO-Architecture-Vision) 
- Where we might go in the near term

#### [Object documentation, 2014-15](ISETBIO-Internals) 
- An initial stab at data structure documentation
