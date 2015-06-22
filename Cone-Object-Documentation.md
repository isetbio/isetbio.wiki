#### Overview
* This object contains parameters that describe cones, things like outer segment diameter, cone type, etc.  It is used by the Sensor object to define cone spectral quantal efficiency.

#### Questions
* Should this be called Cone?  I think a cone is probably a more general thing that includes the outer segment, inner segment, etc.  I might call this a Transduction object instead, as really what it helping us do is model the transduction of light from the incident irradiance. If we changed the name, that would give us the opportunity some day to write a Cone object that enclosed several others.

#### Action items

#### Relevant tutorials/validations