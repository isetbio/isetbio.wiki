<summary> The oiSequence class was created to represent certain simple stimuli, mainly those that are used in psychophysical experiments. The oiSequence is used as input to the cone mosaic compute. </summary>

## The oiSequence object
The idea behind the oiSequence is this:  Many psychophysical stimuli are created by combining weighted sums of two fixed stimuli.  We can represent these stimuli compactly with just the two retinal images (oi) and a time series of weights that describes how the two images should be combined. The oiSequence is created by identifying the two OIs and the series of weights that modulate one of them. We refer to the OIs as oiFixed and oiModulated, and the time series of weights as the modulationFunction.

For example, the oiFixed might be a steady background and the oiModulated might be a Gabor patch (Gaussian-enveloped harmonic). The modulationFunction might be a set of weights that increase and decrease over time (Gaussian).  As the weights rise from 0 to a peak and back to 0, the stimulus is dominated by the fixed background, the modulated Gabor, and then the background.  This controls the contrast of the stimulus

<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/weightedSum.gif">
</p>

<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/oisHarmonic.gif" width="64" height="64">
</p>

The tutorial [t_oisCreate.m](https://github.com/isetbio/isetbio/blob/master/tutorials/t_oisequences/t_oisCreate.m) illustrates a high level interface, through the oisCreate function, for creating various oiSequence objects.  

### Creating 

### An example

## Computation

### Calculating

### Vernier example
