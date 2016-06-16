#### Overview
* This object contains parameters that describe cones, things like outer segment diameter, cone type, etc.  It is used by the Sensor object to define cone spectral quantal efficiency.

#### Questions
* Should this be called Cone?  I think a cone is probably a more general thing that includes the outer segment, inner segment, etc.  I might call this a Transduction object instead, as really what it helping us do is model the transduction of light from the incident irradiance. If we changed the name, that would give us the opportunity some day to write a Cone object that enclosed several others.

#### Action items

We are eliminating the sensor object and replacing it with a cone mosaic object.

The cone mosaic object will represent absorptions as an row x col x time matrix

We are thinking about representing photocurrent as part of this object as well, though we might break it out.

Integration time and sample time are going to be treated as the same thing.  We will use only integration time (exposure duration) and assume that sampling rate is the same as integration time.  This leaves the issue of how we deal with the photocurrent calculation at a much finer rate as part of that code.  It seems like we need to have a very fine exposure duration if we are going to run the photocurrent calculation.


#### Relevant tutorials/validations