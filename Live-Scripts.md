
_TODO: Flesh out mini-summaries_

We have a number of detailed [MATLAB live scripts](https://www.mathworks.com/help/matlab/matlab_prog/what-is-a-live-script-or-function.html) that illustrate the usage of ISETBio. These are contained in a sister repository called [ISETBioLiveScript](https://github.com/isetbio/ISETBioLiveScript). We recommend these tutorials for users who want to see ISETBio in action with specific analyses. The following is a list of currently available live scripts:

## Human
### Cone Mosaic
* **ls_computingWithEccentricityVaryingHexMosaics** - Script illustrating how to compute with hexagonal, eccentricity based cone mosaics that are centered at non-zero eccentricities
* **ls_computingWithRegularHexEccentricMosaics** - Script illustrating how to compute with regular hexagonal cone mosaics that are centered at non-zero eccentricities
* **ls_humanConeMosaicAndPSF** - Script illustrating the relationship between cone spacing and point spread function in the default cone mosaic and optics models for the treeshrew and the human visual system
### Recipes
* **ls_coneIsomerizationsFromRGBImageOnDisplay** - Introductory script illustrating how to compute cone mosaic excitation responses to an ISETBio scene generated from a jpeg file.
* **ls_coneIsomerizationsFromSceneOnDisplay** - Introductory script illustrating how to compute cone mosaic excitation responses to an ISETBio scene.
* **ls_conePhotocurrentsFromSceneOnDisplay** - Introductory script illustrating how to compute cone mosaic photocurrent responses in the presence of fixational eye movements.
* **ls_fitPsychometricFunction** - Introductory script illustrating how to fit a Weibul function to psychometric data (performance as a function of stimulus contrast)
* **ls_inferenceBinarySVM** - Introductory script illustrating how to run an SVM classifier to measure discrimination performance between 2 stimuli.


## Species Agnostic
### Scene
* **ls_sceneForStimulusOnDisplay** - Introductory script illustrating usage of the @display and @scene ISETBio objects.
## Tree Shrew
### Cone Mosaic
* **ls_coneMosaicAndPSF_TreeShrew_Vs_Human** - Script illustrating the relationship between cone spacing and point spread function in the default cone mosaic and optics models for the treeshrew and the human visual system
* **ls_coneMosaicTreeShrew** - Introductory script illustrating aspects of the TreeShrew cone mosaic
* **ls_coneQuantalEfficiencies_TreeShrew_Vs_Human** - Script illustrating the relationship between human and treeshrew cone quantal efficiencies and excitation levels

### Optics
* **ls_optics_TreeShrew_Vs_Human** - Script illustrating differences in retinal illuminance caused by differences in the optics of human and treeshrew models
* **ls_opticsTreeShrew** - Introductory script illustrating aspects of the TreeShrew optics
### Recipes
* **ls_treeShrewConeIsomerizationsFromJPEGSceneOnDisplay** - Introductory script illustrating how to compute treeshrew cone mosaic excitation responses to an ISETBio scene from a JPEG scene.
* **ls_treeShrewConeIsomerizationsFromSceneOnDisplay** - Introductory script illustrating how to compute treeshrew cone mosaic excitation responses to an ISETBio scene.
