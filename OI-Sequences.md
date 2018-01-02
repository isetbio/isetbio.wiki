<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/oisHarmonic.gif" width="64" height="64">
</p>
<summary> The oiSequence class was created to represent certain simple stimuli, mainly those that are used in psychophysical experiments. The oiSequence is used as input to the cone mosaic compute. </summary>

## The oiSequence object
The idea behind the oiSequence is this:  Many psychophysical stimuli are created by combining weighted sums of two fixed stimuli.  We refer to these as the oiFixed and oiModulated.  For example, the oiFixed might be a steady background and the oiModulated might be a Gaussian-enveloped harmonic (Gabor patch).  The over time, as the contrast of the Gabor stimulus comes and goes, the stimulus would be described as

<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/weightedSum.gif">
</p>

The tutorial [t_oisCreate.m](https://github.com/isetbio/isetbio/blob/master/tutorials/t_oisequences/t_oisCreate.m) illustrates a high level interface, through the oisCreate function, for creating various oiSequence objects.  

This expression $\sqrt{3x-1}+(1+x)^2$ is an example of a TeX inline equation in a **[Markdown-formatted](http://daringfireball.net/projects/markdown/)** sentence.

### Creating 

### An example

## Computation

### Calculating

### Vernier example
