* A general introduction to the scene structure and functions is in the live script _tls_oiIntroduction.mlx_ and the script 
[t_oiIntroduction](https://github.com/isetbio/isetbio/blob/master/tutorials/t_optics/t_oiIntroduction.m) 
* _(This page is under construction.) _For more information see [retinal image data and functions](retinal-image-pages).
***

ISETBIO represents the image incident at the retinal surface (the spectral irradiance image) in a structure. The code  typically refers to the retinal image as the **optical image(oi)**, because of the historical roots of ISETBIO.  

The units of irradiance are photons/sec/nm/m^2. The spectral irradiance image typically is calculated from the scene spectral radiance image using a shift-invariant, wavelength-dependent, optics model. The [retinal image pages](retinal-image-pages) describe more complex image formation models that account for depth and geometric distortion.

This code snippet creates a standard version of the human optics, computes the retinal irradiance, and visualizes the result:

    scene = sceneCreate('rings rays'); scene = sceneSet(scene,'fov',1);
    oi = oiCreate('human'); oi = oiCompute(oi,scene);
    ieAddObject(oi); oiWindow;

![oi window](https://github.com/isetbio/isetbio/wiki/images/oiWindow1.png)

## Optical image parameters
The yellowish appearance of the retinal irradiance image arises from the human lens wavelength transmission function.  The lens transmission properties are defined in the @lens class, and which includes a density parameter. The default, shown here, is the standard caucasian, non-smoker's lens transmission function.

## Optics models 

By default, the retinal image is calculated using shift-invariant but wavelength-dependent optics. Two sets of shift-invariant parameters are easily incorporated: diffraction-limited optics and Zernike polynomials that define lens wavefront aberrations. 

_This page rest of this page is under construction._

## Optical image computing

Description of oiCompute and link to compute page.

### Diffraction

Pointer to diffraction tutorials in ISET.

### Human optics

Pointer to tutorials in ISET.

Additional pages here for Zernike polynomial Wavefront parameterization of shift invariant linear systems

## Optical image sequences (@oiSequence)

[Retinal image sequences](OI-Sequences)

## Notes

A.  Maybe we should relabel all this retinal image.  It is only optical image because of ISET.
