##Retinal Ganglion cells
Retinal ganglion cells are represented using the ir (inner retina) and rgcMosaic classes. The ir object stores general properties of the retinal patch, while the rgcMosaic object represents a mosaic of RGCs of a specific cell type. The ir object stores rgcMosaic objects in its mosaic property field.

The rgcMosaic object takes a bipolar object as input, and constructs a mosaic of the appropriate diameter, with individual spatial receptive fields sized appropriately according to the eccentricity of the bipolar mosaic. 
The user may choose from several computational models:

* [The linear model](LinearRGC): see  Chichilnisky and Kalmar, "Functional asymmetries in ON and OFF ganglion cells of primate retina." The Journal of Neuroscience 22.7 (2002).

* [The linear-nonlinear-Poisson (LNP) model](LNP): see Pillow, Paninski, Uzzell, Simoncelli & Chichilnisky, J. Neurosci (2005).

* [The coupled generalized linear model (GLM)](GLM): see Pillow, Shlens, Paninski, Sher, Litke, Chichilnisky & Simoncelli, "Spatio-temporal correlations and visual signaling in a complete neuronal population." Nature 454.7207 (2008).

All of the computational models produce a linear response, and the LNP and GLM generate spikes over a number of trials as output. The outputs can be used for a computational observer to discriminate between stimuli, and in the near future will feed into models of the LGN and V1.

Properties of the ir object:
* name:      animal, ir; example: 'macaque ir'
* row:       N Stimulus row samples
* col:       N Stimulus col samples
* spacing:   Stimulus input spacing (um)
* timing:    Stimulus input time step (sec)
* eyeSide:   Left or right eye
* eyeRadius: Position of patch in radius
* eyeAngle:  Angle (degrees)
* temporalEquivEcc: calculated from retinal position, see retinalLocationToTEE
* numberTrials: number of trials for spike generation
* mosaic: a cell array, where each cell is an rgcMosaic object, which is a subclass of the ir object.

Properties of the rgc object:

* cellLocation: spatial position of each RF in micrometers
* sRFcenter: spatial RF of the center on the receptor grid
* sRFsurround: spatial RF of the surround
* tCenter: temporal impulse response of the center
* tSurround: and of the surround (1 ms timing by default)
* tonicDrive: DC term for linear response
* rfDiaMagnitude: for making movies of response
* responseLinear: Store the linear response after convolution
* responseSpikes: Store the spike times of the responses