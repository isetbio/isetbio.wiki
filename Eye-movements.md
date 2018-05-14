### Introduction
The ISETBIO fixational eye movement model was implemented by Nicolas Cottaris, based on the published work from Engbert, Mergenthaler, Rucci and others cited at the end of this page.  The fixational eye movement model comprises several components that each contribute to how the eye position is updated from time-step to time-step.  These are illustrated in the flow diagram.

<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/fixationalEyeMovementModel.png" width = 384>
</p>

The script `t_fixationalEyeMovementsToIsomerizations` illustrates how to calculate eye movements and plot the path on the cone mosaic.

<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/fixationalEyeMovementExample.png" width = 384>
</p>

### Fixational eye movement methods
The basic steps to create the eye movements are to create the fixational eye movement object and a cone mosaic.



### References

Modeling the control of fixational eye movements with neurophysiological delays (2007).K Mergenthaler, R Engbert. Physical Review Letters 98 (13), 138104

An integrated model of fixational eye movements and microsaccades (2011). R Engbert, K Mergenthaler, P Sinn, A Pikovsky
Proceedings of the National Academy of Sciences 108 (39), E765-E770

Precision of sustained fixation in trained and untrained observers (2012). C Cherici, X Kuang, M Poletti, M Rucci
Journal of Vision 12 (6), 31-31

Contributions of fixational eye movements to the early encoding of visual information. (2012) M Rucci, M Poletti, J Victor, X Kuang Journal of Vision 12 (9), 1123-1123
