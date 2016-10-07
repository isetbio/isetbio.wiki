##Retinal Ganglion cells
Retinal ganglion cells are represented using the ir (inner retina) and rgcMosaic classes. The ir object stores general properties of the retinal patch, while the rgcMosaic object represents a mosaic of RGCs of a specific cell type. The ir object stores rgcMosaic objects in its mosaic property field.

The rgcMosaic object takes a bipolar object as input, and constructs a mosaic of the appropriate diameter, with individual spatial receptive fields sized appropriately according to the eccentricity of the bipolar mosaic. 
The user may choose from several computational models:

* [The linear-nonlinear-Poisson (LNP) model](LNP): see  Chichilnisky and Kalmar, "Functional asymmetries in ON and OFF ganglion cells of primate retina." The Journal of Neuroscience 22.7 (2002); and Pillow, Paninski, Uzzell, Simoncelli & Chichilnisky, J. Neurosci (2005).

* [The coupled generalized linear model (GLM)](GLM): see Pillow, Shlens, Paninski, Sher, Litke, Chichilnisky & Simoncelli, "Spatio-temporal correlations and visual signaling in a complete neuronal population." Nature 454.7207 (2008).

All of the computational models produce a linear response, and the LNP and GLM generate spikes over a number of trials as output. The outputs can be used for a computational observer to discriminate between stimuli, and in the near future will feed into models of the LGN and V1.

## Retinal models

We have written a script to illustrate the consequences of selecting different OS, Bipolar and RGC modeling assumptions.  The script and notes about our preliminary observations are on the [Retinal model comparison page](Retinal model comparison).