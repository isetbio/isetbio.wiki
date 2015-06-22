This page is a work in progress outline of how we might like to rearrange some of our current objects.


## [Scene Object](Scene Object Documentation)
### Overview
* The scene object describes the visual stimulus.  
* We presently work primarily with one type of scene, namely a flat lambertian image as would be displayed on a monitor.  We specify this as spectral radiance at a fixed distance.
* We can go quite a ways with this this type of scene, but someday we may want to work with more complex specifications, such as the input to a computer graphics renderer.
* We currently compute optical images from scenes, using oiCompute.
* I would suggest that for now all we need change about the scene object is to add a type field, and to try to check this field when we pass the scene object to something that computes on it.
• Key methods for scenes have names like sceneCreate, sceneGet, and sceneSet.

### Action items
* Add 'type' to scene, and call what we have 'flatDiffuse'
* Have oiCompute check the type of the scene it is passed, and use this to determine how the optical image is computed from the scene.

## OpticalImage
### Overview
* The scene object describes the visual stimulus.  
* We presently work primarily with one type of scene, namely a flat lambertian image as would be displayed on a monitor.  We specify this as spectral radiance at a fixed distance.
* We can go quite a ways with this this type of scene, but someday we may want to work with more complex specifications, such as the input to a computer graphics renderer.
* We currently compute optical images from scenes, using oiCompute.
* I would suggest that for now all we need change about the scene object is to add a type field, and to try to check this field when we pass the scene object to something that computes on it.
• Key methods for scenes have names like sceneCreate, sceneGet, and sceneSet.


Sensor

OuterSegment