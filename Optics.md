ISETBIO represents the image incident at the retinal surface (the spectral irradiance image) in a structure that we call the optical image (oi).  The spectral irradiance image is calculated from the scene spectral radiance image using a shift-invariant, wavelength-dependent, optics model. The units of irradiance are photons/sec/nm/m^2. 

Scripts that illustrate how to create and manipulate the [optical image and optics are here.](http://imageval.com/wiki/doku.php?id=optics_scripts)  That page, which is part of ISET, includes methods for calculating with more (shift-variant) optical models.  But those ray-trace models are not included in ISETBIO.  

To create a standard version of the human optics, compute the retinal irradiance and visualize the result, you can do this:

    scene = sceneCreate('rings rays'); 
    scene = sceneSet(scene,'fov',1);
    oi = oiCreate('human');
    oi = oiCompute(oi,scene);
    ieAddObject(oi); oiWindow;

![oi window](https://github.com/isetbio/isetbio/wiki/images/oiWindow1.png)

There are several cases of the shift-invariant optics that are easy to specify.

### Diffraction

### Human optics

Zernike polynomial Wavefront parameterization of shift invariant

