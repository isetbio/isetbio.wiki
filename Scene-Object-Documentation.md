## Overview
* The Scene object describes the visual stimulus.  
* We presently work primarily with one type of scene, namely a flat lambertian image as would be displayed on a monitor.  We specify this as spectral radiance at a fixed distance.
* We can go quite a ways with this this type of Scene object, but someday we may want to work with more complex specifications, such as the input to a computer graphics renderer.
* We currently compute OpticalImage objects from Scenes objects, using oiCompute.
* I would suggest that for now all we need change about the scene object is to add a type field, and to 
* We also have a Display object.  To what degree do our Scene objects know about our Display objects?
• Key methods for scenes have names like sceneCreate, sceneGet, and sceneSet.

### Action items
* Add 'type' to scene, and call what we have 'flatDiffuse'.  Try to check this field when we pass the scene object to something that computes on it.
* Have oiCompute check the type of the Scene object it is passed, and use this to determine how the optical image is computed from the scene.
* Understand how Display objects do or don't interact with Scene objects.