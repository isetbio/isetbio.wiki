#### Overview
* I think our idea with this is that it be an overarching object that controls a set of calculations. 
* It would hold Scene, OpticalImage, Sensor, EyeMovement objects, and be responsible for running calculations as well as possibly caching intermediate results.

#### Questions
* A general question if we go with a hierarchical organization is who is in charge of parameters shared by subobjects.  A natural one that goes all the way down is spectral sampling.  My inclination is that the highest level entity that specifies something should have whatever it says used by anything it encloses.  I wonder if some sort of attach method (such as eyeballAttach(eb,sensor) would be useful, where the explicit attaching was responsible for ensuring consistency by having attached objects get their data from the thing they are attached to would make sense.

#### Action items

#### Relevant tutorials/validations