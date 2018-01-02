<summary> The oiSequence class was created to represent certain simple stimuli, mainly those that are used in psychophysical experiments. The oiSequence is used as input to the cone mosaic compute. </summary>

## The oiSequence
Many psychophysical stimuli are created by combining weighted sums of two fixed stimuli.  We can represent such a stimulus sequence compactly with two retinal images (oi) and a time series of weights that describes how to combine the two images. The oiSequence is instantiated by identifying the two OIs and the series of weights that modulate one of them. We refer to the OIs as oiFixed and oiModulated, and the time series of weights as the modulation function. One more variable, the sampleTimeSeries, defines the timing between each of the weights in the modulation function.

For example, the oiFixed might be a steady background and the oiModulated might be a Gabor patch (Gaussian-enveloped harmonic). The modulationFunction might be a set of weights that increase and decrease over time (Gaussian).  As the weights rise from 0 to a peak and back to 0, the stimulus is dominated by the fixed background, the modulated Gabor, and then the background.  This controls the contrast of the stimulus
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/weightedSum.gif">
</p>

Here is the stimulus
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/oisHarmonic.gif" width="64" height="64">
</p>

This example implements a 'blend' of the oiFixed and the oiModulated.  It is also possible to combine the two stimuli with a simple summation, as in
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/sum.gif">
</p>
Any stimulus in which there is a fixed background and stimulus flashed onto that background can be represented this way.

### Creating 
The tutorial [t_oisCreate.m](https://github.com/isetbio/isetbio/blob/master/tutorials/t_oisequences/t_oisCreate.m) shows how to make various simple oiSequences using the oisCreate function. 

### An example

## Computation

### Calculating

### Vernier example
