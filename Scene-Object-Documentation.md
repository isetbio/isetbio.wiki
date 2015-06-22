#### Overview
* The Scene object describes the visual stimulus.  
* We presently work primarily with one type of scene, namely a flat lambertian image as would be displayed on a monitor, or as would be generated when flat diffuse surfaces are illuminated by spatially uniform diffuse light.  This type of scene is characterized by spectral radiance at a fixed distance.
* We can go quite a ways with this type of Scene object, but someday we may want to work with more complex specifications, such as the input to a computer graphics renderer.
* We currently compute OpticalImage objects from Scenes objects, using oiCompute.
* Key methods for scenes have names like sceneCreate, sceneGet, and sceneSet.

#### Questions
* We also have a Display object.  To what degree do our Scene objects know about our Display objects?

#### Action items
* There is a type field in the Scene object, but it seems to get set to 'scene'.  We might actually start using it and be a little more specific.
* If we don't already, we should check the type field when we pass the Scene object to something that computes on it.
* Understand how Display objects do or don't interact with Scene objects.

#### Relevant tutorials/validations