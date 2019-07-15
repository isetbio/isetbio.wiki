As you begin utilizing ISETBio and other ISET* repositories, it can feel overwhelming to determine what is needed to begin. In the interest of clarity and further understanding, a recommended set of tutorials to set yourself up for success comes from sections of Scene, Optics, Cones, and Eye Movements, in that order. Some of the recommended tutorials, and their descriptions are listed below. Feel free to explore the Contents.m files in the tutorials folders for quick descriptions of what the tutorials will cover. As a note, the t_(topic)Introduction tutorials are usually a great place to start for any section.

# Getting started:
## Scene

### t_sceneIntroduction

ISETBIO is structured around a few key objects. Conceptually, the first two are  the scene (spectral radiance) and the optical image (spectral irradiance at the retina). The next objects are the cone mosaic, the bipolar layer, and then the retinal ganglion cell layer.
This script illustrates the ISETBIO  scene and describes how to program with the ISETBIO style. Using ISETBIO objects properly will make your code and analysis are much easier to understand.
For scene and oi representations there are six fundamental operations:

	Create
	1. Set Parameters
	2. Get Parameters
	3. Compute
	4. Plot
	5. A Window Function.

This tutorial demonstrates how to setup a simple ISET scene, which describes a spectral radiance field.  For the
this introductory tutorial we  work with a simple planar radiance image, such as the image on a display surface. Going through this tutorial will introduce you to some of the get, set, and plot commands of the scene object.   

### t_sceneRGB2Radiance

This very short tutorial demonstrates how to create an ISET scene for a given bitmap using a specified display. This is equivalent to displaying an image on a given monitor and converting the display's radiance into an ISET scene object. For a more in-depth look at displays, see the next tutorial. 

### t_displayIntroduction

This is a more in-depth tutorial on modeling displays. In this script, we first demonstrate how to create a display object. Next we show you how to set, get and plot certain parameters such as the gamma table, the white point, or the display primaries. Lastly, we use the display and a JPG image to create a ISET scene object. This ISET scene models the scene radiance emitted from the monitor when displaying the given image.   

## Optics

This next section introduces the ISET object "optical image" or OI. The OI describes the irradiance field at the retina surface. It is computed from the scene (radiance), and the optics. The optics object is typically stored in a slot within the optical image.

**A note on ISETCam v. ISETBio**

ISETBio is a variation of an older toolbox called ISETCam (historically called ISET). While ISETBio models the human eye from scene radiance to cone absorptions, ISETCam models cameras and imaging systems from scene radiance to raw sensor data and beyond. We note this here, because ISETBio and ISETCam begin to branch from each other as we start to model the optics. 

Some of the optical image tutorials were originally from ISETCam. As a result, you may see references to camera lens terminology when browsing through the scripts in t_optics. These ISETCam tutorials are still relevant because of the overlap between human optics and camera optics. However, to start, we've listed only human optics tutorials below.

### t_humanLineSpreadOI.m

This short starting tutorial calculates the retinal irradiance of a line stimuli over different wavelengths. We use an estimated human optics model from Marimont and Wandell in this tutorial. We use more recent wavefront aberration data in the next tutorial. 

### t_wvfZernickeSet

This tutorial calculates the retinal irradiance of a scene using wavefront aberration data. As shown in the script, the wavefront starts off as its own object, but is eventually "pushed" into the optical image. We also demonstrate how to adjust Zernicke coefficients after loading wavefront aberration data. The effects of changing defocus and adding astigmatism can be seen on the retinal irradiance.

### t_wvfThibosModel

Next, we go into more detail on wavefront aberration data. This tutorial shows you how to load aberration data from Larry Thibos' statistical model and plots several PSF's from one random individual generated from the model. In a manner similar to the previous tutorial, wavefront objects created with the Thibos data can also be converted into an optical image and used to calculate the retinal irradiance from a scene.

## Cones

### t_conesMosaicBasic

Show how to create a cone mosaic object and compute cone isomerizatoins across a set of small eye movements. This lets you look at the result in the coneMosaic window. (Note: Does not show programmatic field access.)

### t_conesMosaicHexReg

Generate and use a hexagonal mosaic with fixed (but custom) cone spacing and inner segment diameter.
This shows how to generate a custom regular hexagonal mosaic, including a desired cone spacing and inner segment diameter. Here we allow S-cones even at the foveola, and a 4-fold spacing between L/M cones. Then show how to compute the isomerizations for this mosaic to a simple stimulus.

## Eye Movements

(Note: This entire folder contains a number of well-documented and informative tutorials.)

### t_fixationalEM

Demonstrate how to generate fixational eye movements and how to do this for a cone mosaic.


### t_fixationalEyeMovementsCharacterize

Computes key characteristics of emPaths and explores how these differ for different micro-saccade strategies the @fixationalEM object.
This function can take a while to run. You can flip useparfor to true and speed up the calculation - if your machine is set up to run in that mode. To do that, your startup must execute without a response!
The examined characteristics of the emPaths are:
*  velocity
*  fixation span
*  power spectal density
*  displacement analysis

### t_fixationalEyeMovementsTypes

Examine eye movement paths using different 'microSaccadeType' parameters. The fixation maps are a bit different for microsaccades that are generated using the 'heatmap/fixation based' strategy vs. the 'stats based' strategy. The heatmap/fixation strategy results in fixation maps that are a bit wider along the horizontal and vertical axes.

# Next steps:
## oiSequences

### t_oiSequence

This is a demonstration of the oi sequence class...
An oiSequence describes a dynamic retinal image, essentially a retinal image video.  The oiSequence is not a general video, but it applies to the case in which there is one basic stimulus that is either mixed with a background or whose contrast is scaled over time.  Eye movements are also included.  This simplification enables us to compute many psychophysical stimuli efficiently; but it is not completely general.

### t_oisCreate

The oisCreate function produces some classic psychophysical stimuli as oiSequences. This script shows how to use that function.
The script creates Gaussian envelope harmonic (Gabor) oiSequences for both monochrome and color, Vernier stimuli, and a flash.
Implementing directly with the oiSequence() class is illustrated in the script t_oiSequence.m

## outerSegment

### t_linearFilters

Computes L-, M- and S-cone outer segment photocurrent responses to luminance step stimuli of fixed height presented on different backgrounds. Visualizes isomerization responses, outer segement impulse responses and outersegment photocurrent responses.
This tutorial mainly shows how the background luminance (adapting stimulus) affects the cone outer-segment linear impulse response (luminance adaptation) and, thus, the ensuing cone photocurrent responses, and how this adaptation depends on cone type.

### t_osLinearize

Illustrates foveal and peripheral cone outer segment temporal impulse responses using the osBioPhys object at different mean intensities. This has a some overlap with t_soFoveaPeriphery. The difference is that this calls through the os linearFilters methods, whereas t_osFoveaPeriphery exposes the underlying calls to the osBioPhys object. In t_osFoveaPeriphery the raw response to an incrmenet in the dark is shown. Here the impuluse response starts at zero and shows the differential response to a stimulus on a steady background.
Note the different current scales for foveal and peripheral responeses. The foveal response is larger and slower.

## Wavefront

### t_wvfHuman

Use the WVF methods to create an approximation to human optics in isetbio, and compare to Marimont and Wandell model.

### t_wvfPlot

Illustrate a number of ways to create plots of the wvf structure using the wvfPlot call.

### t_wvfZernike

This tutorial explains a method of representing the wavefront aberration function using a set of functions known as Zernike polynomials. The wavefront aberration function models the effect of the human cornea, lens, and pupil on the optical wavefront propagating through them. Absorption is modeled by an amplitude < 1, and phase aberrations are modeled by a complex phasor of the form
	exp(i * 2 * pi * [summation of Zernike polynomials] / wavelength)
From Fourier optics, the eye's point spread function (PSF) can be computed from the wavefront aberration function, or pupil function, by taking the Fourier transform: PSF = fft2(pupil function). We tend to do this through PsfToOtf, however, so that we can keep all the fftshift and ifftshift information consistent across routines. See also OtfToPsf.
The Zernike polynomials form an orthogonal basis set over a unit disk. They are useful because they can isolate aberrations into separate components, each of which is given a weight and has potential for being corrected. For example, rather than seeing an entire aberrated wavefront, we can instead look at the amount of astigmatism in the 45 degree direction and how it contributes to the PSF on its own by knowing the measured Zernike coefficient associated with it.
The tutorial:
*  Introduces the concept of Zernike polynomials
*  Shows pupil function & how it is formed using Zernkie polynomials
*  Shows associated point-spread functions for given pupil functions
*  Demonstrates and explains longitudinal chromatic aberration
*  Demonstrates and explains Stiles-Crawford effect
*  Looks at measured human data and shows how eyeglasses only allow us to correct certain wavefront aberrations.
The fact that for an aberrated eye, the best optical quality does not occur when nominal defocus wl matches the calculated wavelength is not considered here, but can be quite important when thinking about real optical quality. An interesting extension of this tutorial would be to use a figure of merit for the optical quality (e.g., the Strehl ratio) and show how it varies as a function of defocus.

-------
Structures and classes

Organization of scene and oi calculations
Compute, Set, Get, Plot, Window

Cone mosaic, bipolar, RGC objects
Compute, Set, Get, Plot, Window



