The cone mosaic class incorporates the parameters and methods for transforming the optical image (retinal irradiance) into cone absorptions and cone photocurrent.  A simple example of computing a snapshot is this:

    % Snapshot with a 50 ms integration time, no eye movements
    scene = sceneCreate('radial lines');
    fov = 0.5; scene = sceneSet(scene,'fov',fov);
    oi = oiCreate('human');  oi = oiCompute(oi,scene);
    cmosaic = coneMosaic; cmosaic.setSizeToFOV(fov); cmosaic.compute(oi);
    cmosaic.window;

### Eye movements
There are two methods to compute a time series of absorptions and current. A first method relies on simulating a series of eye movements using the emCreate structure. 

    % Eye movements at a 1 ms time base
    cmosaic.integrationTime = 1e-3; cmosaic.emGenSequence(100); 
    cmosaic.compute(oi);
    cmosaic.window;

### OI sequence

A second method relies on simulating a time varying stimulus representation through the @oiSequence class. See [OI sequences](OI-Sequences) for how these are built. You can use the two methods (eye movements and @oiSequence) in combination.

    for ii=2:-1:1
      tParms(ii) = harmonicP;
      tParms(ii).freq = 4; 
      tParms(ii).GaborFlag = 0.2;
      tParms(ii).row = 128; tParms(ii).col = 128;
    end
    tParms(2).contrast = 1; tParms(1).contrast = 0; 
    sParms.fov = .5;
    weights = fspecial('gaussian',[1 100],20); weights = weights/max(weights);
    oisHarmonic = oisCreate('harmonic','blend',weights,'tparams',tParms,'sparams',sParms);
    oisHarmonic.visualize;

## Computing absorptions

The cone absorptions transform the retinal irradiance (optical image) into absorptions. These are computed in the function coneMosaic.compute(oi).  The computation matches the values obtained from several other methods, including ISET and the PsychToolbox (see v_Colorimetry, v_XXX).

#### Controlling absorption noise

The photon noise can be controlled by setting the coneMosaic.noiseFlag = {'random','frozen','none'}.  If you choose frozen, then the noise seed will be '1' by default.  See the script t_coneMosaicAbsorptionNoise.m for examples.

#### Aside
We are debating whether to refer to absorptions and isomerizations separately.  Absorptions mean a photon that has been absorbed by a photopigment molecule.  An isomerization means that the absorption further led to the photochemical cascade that produces photocurrent. For now, we use only the word absorption, and we treat the failures to initiate the cascade as a scale parameter that should be part of the photogpiment quantum efficiency.  If this is a big deal to you, please consider the priorities in your life more closely.

## Computing photocurrent

The [outersegment object](Outer Segment) is a slot in the cone mosaic object (coneMosaic.os).  The outer segment object manages the conversion of isomerizations (R*) to photocurrent (pA).  

There are two (related) models that can be selected to compute photocurrent.  The core model is the Biophysical model developed by the Rieke lab.  This is a nonlinear calculation that is managed by the @osBioPhys class. When the stimulus under test is mostly a constant illumination level with moderate contrast, then we speed up the calculation using the @osLinear class.

In both cases, we control the photocurrent noise model in coneMosaic.os.noiseFlag.  This can be one of three different options, {'random','frozen','none'}.

### Biophysical Model (@osBioPhys)

The core calculation converting absorptions to current is based on  [a biophysical model](Absorptions to current) developed in the Rieke lab. That model predicts the dynamics of the photocurrent response to light and documents the light adaptation present at the level of the photoreceptors.  The general model was fit to achromatic natural scene data with simulated eye movements.

The model parameters differ depending on eccentricity.

### Linear Model (@osLinear)

See Issues:  Computation of Impulse Response (IR) in biophysics-based linearized os #195

The linear model is a local linear approximation of the @osBioPhys model.  

For a known background background level, we calculate the impulse response to a small perturbation of the photon rate.  The photocurrent response to this small, brief, perturbation is the temporal impulse response function of the linear model. The @osLinear calculation calculates three impulse response functions, one for each of the three cone classes.  This is necessary because each cone type is experiencing its own background rate.  

The calculation is relatively fast because the photocurrent can be calculated by the convolution of the isomerizations (R*) with the impulse response function.

The impulse response functions are stored in osLinear.lmsConeFilter, and they can be computed directly using osLinear.linearFilter

