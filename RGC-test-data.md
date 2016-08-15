Simple stimuli for testing RGC models.

##Moving bar 

A white moving bar is swept from left to right on a gray background. 

<img src="images/barMovie.gif" width="500" align=center>

Each position in the image represents an RGC, and the spiking activity of the RGCs shows the bar sweeping from left to right.

See t_rgcBar.m.

##Drifting Gabor

A Gabor with a relatively low spatial frequency is drifted in phase.

<img src="images/gaborMovie.gif" width="500" align=center>

The PSTH of the RGC mosaic shows the Gabor drifting in phase.

See t_rgcGabor.m.

##Rings and rays with eye movements

The radiating rings and rays stimulus is presented, with simulated eye movements.

<img src="images/rgc_rings_rays_image.png" width="500" align=center>

The rings and rays stimulus optical image (left) and the average PSTH for the RGC mosaic (right).

<img src="images/ringsRaysMovie.gif" width="500" align=center>

The PSTH of the RGC mosaic in response to the rings and rays stimulus with eye movements.

See t_rgcRingsRays.m.

##Resolution targets ('g') with eye movements

The letter 'g' is presented with simulated eye movements.

<img src="images/rgc_letter_image.png" width="500" align=center>

Left: an optical image of the letter 'g' stimulus. Right: the average PSTH for the RGC mosaic.

See t_rgcLetter.m.


* Large field gratings
* White noise
* Intensity ramp
* Natural scene examples with eye movements