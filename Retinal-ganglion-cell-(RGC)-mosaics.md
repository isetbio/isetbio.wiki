To extend the functionality of ISETBio beyond the representation provided by the cone mosaic, we are building image-computable models of RGC mosaics. These mosaics are generated using a novel computational framework which
synthesizes continuously-varying receptive fields (RFs) by integrating published anatomical, physiological, and optical quality measurements, all of which are available as a function of eccentricity. This approach allows us to synthesize mosaics of RGCs across the retina, from the fovea out to 30 degrees along the four principal meridians, whose visual and retinal space referred properties are constrained by multiple data sources. The developed RGC models are designed so as to separate the impact of the optics and the encoding by the cones from that of post-receptoral retinal circuitry.

Currently, only ON-center midget RGC mosaic models are implemented, but we plan to extend to more types of RGC mosaics soon. 
***

## Midget RGC (mRGC) mosaics

The first RGC mosaic we modeled is that of the linear spatiochromatic receptive field (RF) of ON-center midget RGCs. The synthetic mRGC RFs spatially pool signals from the cone mosaic directly, within their center and surround mechanisms which are derived by integrating (a) anatomical data, specifically the eccentricity varying density of cones and mRGC RFs across the retina, (b) physiological data, specifically, in-vitro characterizations of RF center overlap in the periphery, and in-vivo characterizations of the spatial transfer function of mRGCs across eccentricity, and (c) physiological optics data, specifically, wavefront-aberration derived polychromatic optical point spread functions, which also vary across eccentricity. The derived mRGC RF model is a useful approximation for mRGC responses to stimuli comprised of modest contrast perturbations around a background. Additional aspects that shape the responses of midget RGCs, such as the nonlinear effects of phototransduction at the cones, spatial and static nonlinearities, temporal dynamics, and physiologically-calibrated noise are coming.

Here we describe how one can use the developed mRGC mosaic model to:
* compute estimates of responses of the mosaic of ON-center mRGCs using precomputed mRGC mosaics that are synthesized at a range of eccentricities and which are available in ISETBio, and
* synthesize denovo mRGC mosaics at any eccentricity within the central 60 degrees

***
Various mRGC mosaic tutorials can be found in `https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc`.

\
The following table provides a brief description of each one.

| Tutorial name      | Description |
| ----------- | ----------- |
| **Basic tutorials using prebaked mRGC mosaics** |
| [t_mRGCMosaicVisualizeWithOptics.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicVisualizeWithOptics.m) | Visualize a previously synthesized mRGC mosaic and the optics that were used for its synthesis |
| [t_mRGCMosaicInspect.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicInspect.m) | Visualize an mRGCMosaic and cone pooling maps of individual cells |
| [t_mRGCMosaicBasicComputation.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicBasicComputation.m) | Perform a basic computation with an mRGC mosaic |
| **Advanced tutorials using prebaked mRGC mosaics** |
| [t_mRGCMosaicEnableSurroundSconeInputs.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicEnableSurroundSconeInputs.m) | Enable S-cone input to mRGC surrounds which are built with L/M-only input |
| **mRGC mosaic synthesis and validation tutorials** |
| [t_mRGCMosaicSynthesizeAtStage1.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicSynthesizeAtStage1.m) | Denovo synthesis of the spatial position lattices of cones and/or mRGC RF center positions (stage 1)|
| [t_mRGCMosaicSynthesizeAtStage2.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicSynthesizeAtStage2.m) | Denovo synthesis of an mRGC mosaic at different sub-stages of cone-to-mRGC RF center connectivity (stage 2)|
| [t_mRGCMosaicSynthesizeAtStage3.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicSynthesizeAtStage3.m) | Denovo synthesis of an mRGC mosaic at different sub-stages of cone-to-mRGC RF surround connectivity (stage 3)|
| [t_mRGCMosaicBasicValidationAgainstCronerAndKaplan.m](https://github.com/isetbio/isetbio/tree/main/tutorials/mrgc/t_mRGCMosaicBasicValidationAgainstCronerAndKaplan.m) | Validate a synthesized mRGC mosaic against the in-vivo data of Croner&Kaplan '95 |

***
## Configuring ISETBio to access RGC resources and run RGC simulations
To run RGC code, users must update their local isetbio prefs with the following information: 
* the directory path to which intermediate computation results will be saved 
* the directory path to which generated graphics will be saved

\
To do so edit` RGCMosaicConstructor.helper.utils.generateLocalPrefs` and populate the `case 'YOUR_COMPUTER_NAME'` switch case as follows:
```
   % Paths to the root directory in your computer where you want the RGC resources/figures to be saved
   rgcResourcesRootDir = 'path to a root directory ';
            
   % Directory where all the mosaic generation intermediate data will be stored
   intermediateDataDir = fullfile(rgcResourcesRootDir,'IBIO_rgcMosaicResources/denovo/intermediateFiles/ONcenterMidgetRGCmosaics');
            
   % Directory where generated figures will be saved
   figurePDFsDir = fullfile(rgcResourcesRootDir,'ManuscriptSupportMaterials/denovo/PLOS2024/figures');

   % Whether the code should stop and ask the user if it is OK to generate a missing directory
   queryUserBeforeGeneratingMissingDir = false;
```

\
Next execute
```
RGCMosaicConstructor.helper.utils.generateLocalPrefs()
```

You should now be all set to go!

***
## Loading a previously-generated mRGC mosaic
A list of available prebaked mRGC mosaics and their directory within the ISETBio repository can be obtained as follows:

```
   [theAvailableRGCmosaicFileNames, prebakedMRGCMosaicDir] = mRGCMosaic.listPrebakedMosaics('type', 'ONcenterLinear');
```
which returns a list of filenames for all  mRGC mosaics that are currently existing in ISETBio.

The mosaic filenames have the following format:
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/mRGCMosaicNameEncoding.png">
</p>
which encodes several design choices that went into its synthesis, for example its location on the retina and its size, the optics that were employed to optimize its surround cone pooling, the surround cone pooling optimization method, etc. 

\
Then a prebaked mRGC mosaic can be loaded directly as follows:
```
load(fullfile(prebakedMRGCMosaicDir, mRGCMosaicFilename), 'theMRGCMosaic');
```


Another way of selecting a prebaked mRGC mosaic, other than providing its full name, is by providing the values of the four design specifier parameter values that were used to synthesize it, as follows:
```
% mRGC mosaic design specifier parameters

% (1) coneMosaicSpecies: either 'human', or 'macaque'. 
% The difference is in the relative ratios of cones in the input cone mosaic, 
% which is 2:1 for 'human' and 1:1 for 'macaque';
coneMosaicSpecies = 'human';

% (2) rgcMosaicName: this specifier encodes the eccentricity, 
% size and a number of eccentricity-dependent design choices 
% that were used to optimize the RFs of the mosaic 
rgcMosaicName = 'PLOSpaperTemporal7DegsMosaic';

% (3) opticsSubjectName: the optics subject that was used to optimize the mosaic
opticsSubjectName = 'PLOSpaperSecondSubject';

% (4) targetVisualSTFdescriptor: the visual STF characteristics that was targeted. 
% 'default' indicates that the optimization targeted the mean value 
% of the STF characteristics of the population of macaque mRGCs recorded by Croner & Kaplan
targetVisualSTFdescriptor = 'default';

% Load the mRGCmosaic specified by its design specifier parameters:
theMRGCmosaic = mRGCMosaic.loadPrebakedMosaic(...
        coneMosaicSpecies, opticsSubjectName, rgcMosaicName, targetVisualSTFdescriptor);
```
\
The available options for the four design specifier parameters can be found in:
\
`RGCMosaicConstructor.helper.utils.initializeRGCMosaicGenerationParameters()` 
\
Users can edit this function and enter new values for these parameters to synthesize custom mosaics.



***
## Visualizing mRGC mosaics
Once a mosaic is loaded, we can visualize by calling the `visualize` method:
```
theMRGCMosaic.visualize();
```
which produces a depiction of the RF centers of all cells in the mosaic as illustrated below:
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/fullMRGCmosaicMinCenterConeWeight_0.364.png">
</p>

In this depiction each green ellipse represents the spatial extent of the RF center of each cell in the mosaic. The spatial extent is computed based on the cones whose pooling weight is above a user-defined value, the default being 0.364, which depicts RF centers in a similar way as they are depicted in typical in-vitro studies. 

\
To visualize the full extent of RF center overlap, a lower value of minimum pooling weight can be passed, for example
```
theMRGCMosaic.visualize(...
   'minConeWeightVisualized', mRGCMosaic.minSensitivityForInclusionOfDivergentConeConnections);
```

\
which produces the following visualization of RF centers:
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/fullMRGCmosaicMinCenterConeWeight_0.010.png">
</p>

\
In this visualization, we can  see how RF center overlap as we move towards more peripheral regions from the right portion of the image to the left.

\
We can zoom-in in the mosaic, visualizing the cones pooled by the RF centers of individual RGCs using the following command:
```
theMRGCMosaic.visualize(...
   'identifyInputCones', true, ...
   'identifyPooledCones', true, ...
   'withSuperimposedPSF', thePSF, ...
   'minConeWeightVisualized', mRGCMosaic.sensitivityAtPointOfOverlap);
```

\
This visualization also generates a depiction of the optical point spread function (PSF) that was used during the synthesis of the mosaic, and which corresponds to optics from a human observer at the eccentricity of the synthesized mosaic. Issuing the command above produces the following visualization:
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/zoomedInMRGCmosaicWithPSFminCenterConeWeight_0.364.png">
</p>
in which L-, M-, and S-cones are depicted in magenta, green and purple colors, and line segments from the cones to the mRGC RF centers indicate which cones are pooled by each RF center with a weight >= 0.364. The superimposed contour at the middle of the mosaic depicts the PSF.

\
We can finally zoom-in further, visualizing aspects of the cone pooling maps within the center and surrounds of individual mRGCs using the following command:
```
theMRGCmosaic.visualizeCenterSurroundConePoolingMap(targetRGCindex, ...
    'minConeWeightForVisualizingRFcenterPooling', mRGCMosaic.sensitivityAtPointOfOverlap, ...
    'minConeWeightForVisualizingRFsurroundPooling', 0.001, ...
    'withLineWeightingFunctions', true);
```

which produces the following visualization:
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/RFmap490WithLineWeightingFunctions.png">
</p>

Here, the top left plot depicts, in red and green disks, the L- and M-cones, respectively, that are being pooled by the RF center (outlined by the solid black line) and by the RF surround (outlined by the dashed line). Cones that are not pooled, or whose pooling weights are below the specificed min weights are depicted by the gray disks.

The  bottom left plot depicts the light weighting functions of the RF center (red histogram) and of the RF surround (teal histograms), with weights integrated along the y-axis.

Similarly, the top right plot depicts the light weighting functions of the RF center (red histogram) and of the RF surround (teal histograms), with weights now integrated along the x-axis.

Finally, the bottom right plot depicts the 2D distribution of weights by which cones are pooled by the RF surround mechanism.

***
## Computing with  mRGC mosaics

The basic command for computing the (noise-free) response of an mRGC mosaic is:
```
theNoiseFreeSpatioTemporalMRCMosaicResponse = theMRGCmosaic.compute( ...
            theNoiseFreeConeMosaicExcitationsResponse, ...
            theConeMosaicResponseTemporalSupportSeconds);
```
where
\
`theNoiseFreeConeMosaicExcitationsResponse` is the noise-free response of the mRGC mosaic's input cone mosaic to some retinal image and
\
`theConeMosaicResponseTemporalSupportSeconds` is the temporal support of the input cone mosaic's response.

\
The noise-free response of the input cone mosaic and its temporal support can be computed as:
```
[theNoiseFreeConeMosaicExcitationsResponse, ~, ~, ~, ...
 theConeMosaicResponseTemporalSupportSeconds] = theMRGCmosaic.inputConeMosaic.compute(...
    theStimulusRetinalImage, ...
    'opticalImagePositionDegs', theMRGCmosaic.eccentricityDegs);
```

\
To compute `theStimulusRetinalImage` we need a stimulus and the optics under which the retinal image of the stimulus is computed. The optics can be set to whatever optics the user is interested in. One special case is the optics under which the mRGC mosaic was synthesized. 

When an mRGCmosaic is loaded based on its four design specifier parameter values, the optics at the mosaic's eccentricity, for the optics subject that was used during synthesis of the mosaic can be obtained as follows:
```
[theMRGCmosaic, theOpticsAtTheMosaicEccentricity, thePSFatTheMosaicEccentricity] = ...
    mRGCMosaic.loadPrebakedMosaic(...
        coneMosaicSpecies, opticsSubjectName, rgcMosaicName, targetVisualSTFdescriptor, ...
        'computeTheMosaicOptics', true);
```

\
Alternatively, when we load a precomputed mRGCMosaic directly, using its filename instead of providing its design specifier parameters, the optics at the mosaic's eccentricity can be obtained as follows:
```
visualizePSFonTopOfConeMosaic = ~true;
whichOptics = 'nativeOptics';
customRefractiveErrorDiopters = [];

[theOpticsAtTheMosaicEccentricity, thePSFatTheMosaicEccentricity] = ...
    RGCMosaicAnalyzer.compute.opticsForResponses(...
        theMRGCMosaic, ...
        whichOptics, ...
        customRefractiveErrorDiopters, ...
        visualizePSFonTopOfConeMosaic);
```

Once `theOpticsAtTheMosaicEccentricity` is computed using either of the above methods, `theStimulusRetinalImage` is computed from `theStimulusScene` using the following standard ISETBio call:
```
theStimulusRetinalImage = oiCompute(theOpticsAtTheMosaicEccentricity, theStimulusScene);
```

***
## Visualizing the response of an mRGC mosaic

The response of an mRGCmosaic can be visualized using the following command:
```
theMRGCmosaic.visualize(...
   'activation', theNoiseFreeSpatioTemporalMRCMosaicResponse);
```

***
## Recipe for computing the response of an mRGC mosaic to a static stimulus
A quick recipe for computing the response of an mRGCmosaic to a checkerboard stimulus is provided below:
```

% mRGC mosaic design specifier parameters
coneMosaicSpecies = 'human';
rgcMosaicName = 'PLOSpaperTemporal7DegsMosaic';
opticsSubjectName = 'PLOSpaperSecondSubject';
targetVisualSTFdescriptor = 'default';

% Load the mRGCMosaic and its native optics (optics used to synthesis the mosaic)
[theMRGCmosaic, theNativeOptics] = mRGCMosaic.loadPrebakedMosaic(...
        coneMosaicSpecies, opticsSubjectName, rgcMosaicName, targetVisualSTFdescriptor, ...
        'computeTheMosaicOptics', true);

% Specify parameters of the test stimulus
pixelsPerCheck = 128;
numberOfChecks = 3;

% Generate the stimulus scene
theStimulusScene = sceneCreate(...
     'checkerboard', ...
      pixelsPerCheck, ...
      numberOfChecks);

% Set the stimulus FOV matching its size to the input cone mosaic
% of the employed mRGC mosaic
theStimulusScene = sceneSet(...
     theStimulusScene, ...
    'fov', max(theMRGCmosaic.inputConeMosaic.sizeDegs));

% Compute the retinal image of the stimulus under the mRGCmosaic's native optics
theStimulusRetinalImage = oiCompute(theNativeOptics, theStimulusScene);

% Compute the response of the input cone mosaic to the retinal image of the stimulus
[theNoiseFreeConeMosaicExcitationsResponse, ~, ~, ~, ...
 theConeMosaicResponseTemporalSupportSeconds] = theMRGCmosaic.inputConeMosaic.compute(...
    theStimulusRetinalImage, ...
    'opticalImagePositionDegs', theMRGCmosaic.eccentricityDegs);

% Compute the response of the mRGCmosaic
theNoiseFreeSpatioTemporalMRCMosaicResponse = theMRGCmosaic.compute( ...
            theNoiseFreeConeMosaicExcitationsResponse, ...
            theConeMosaicResponseTemporalSupportSeconds);

% Visualize the response of the mRGCmosaic
theMRGCmosaic.visualize(...
   'activation', theNoiseFreeSpatioTemporalMRCMosaicResponse);

% Visualize the response of the input cone mosaic
theMRGCmosaic.inputConeMosaic.visualize(...
   'activation', theNoiseFreeConeMosaicExcitationsResponse);
```

\
The following figure depicts the activation of the input cone mosaic on the left and of the mRGC mosaic on the right.
<p align="center">
<img src="https://github.com/isetbio/isetbio/wiki/images/rgcMosaics/mRGCs/checkerboardMosaicActivation.png">
</p>


***
## Denovo synthesis of mRGCmosaics
Users can synthesize custom mRGCmosaics at any eccentricity within the central 60 degrees, using different optimization choices.


