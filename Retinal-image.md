* This is a brief overview. More information and examples can be found in the [retinal image pages](retinal-image-pages).
* A general introduction to the scene structure and functions is in the live script _tls_oiIntroduction.mlx_ and the script 
[t_oiIntroduction](https://github.com/isetbio/isetbio/blob/master/tutorials/t_optics/t_oiIntroduction.m) 

***

ISETBIO represents the image incident at the retinal surface (the spectral irradiance image) in a structure that we call the optical image (oi).  The spectral irradiance image is calculated from the scene spectral radiance image using a shift-invariant, wavelength-dependent, optics model. The units of irradiance are photons/sec/nm/m^2. 

Scripts that illustrate how to create and manipulate the [optical image and optics are here.](http://imageval.com/wiki/doku.php?id=optics_scripts)  That page, which is part of ISET, includes methods for calculating with more (shift-variant) optical models.  But those ray-trace models are not included in ISETBIO.  

To create a standard version of the human optics, compute the retinal irradiance and visualize the result, you can do this:

    scene = sceneCreate('rings rays'); scene = sceneSet(scene,'fov',1);
    oi = oiCreate('human'); oi = oiCompute(oi,scene);
    ieAddObject(oi); oiWindow;

![oi window](https://github.com/isetbio/isetbio/wiki/images/oiWindow1.png)

The yellowish appearance of the retinal irradiance image arises because the of the standard human lens wavelength transmission function.  The lens density parameter can be set; the image shown here is the standard caucasian, non-smoker's lens transmission function.

## Optical image parameters

Overview of optics models here.  Parameters page link.

Two basic cases of shift-invariant optics are easy to specify.  Many modifications can be specified by fully specifying the wavelength-dependent Zernike polynomials of the optics wavefront function.

## Optical image computing

Description of oiCompute and link to compute page.

### Diffraction

Pointer to diffraction tutorials in ISET.

### Human optics

Pointer to tutorials in ISET.

Additional pages here for Zernike polynomial Wavefront parameterization of shift invariant linear systems

### Optical Image Sequences (@oiSequence)

[Retinal image sequences](OI Sequences)


#### Minor notes

A.  Maybe we should relabel all this retinal image.  It is only optical image because of ISET.
