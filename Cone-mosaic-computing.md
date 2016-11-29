The cone mosaic class incorporates the parameters and methods for transforming the optical image (retinal irradiance) into cone absorptions and cone photocurrent.  A simple example of computing a snapshot is this:

    % Snapshot with a 50 ms integration time, no eye movements
    scene = sceneCreate('radial lines');
    fov = 0.5; scene = sceneSet(scene,'fov',fov);
    oi = oiCreate('human');  oi = oiCompute(oi,scene);
    cmosaic = coneMosaic; cmosaic.setSizeToFOV(fov); cmosaic.compute(oi);
    cmosaic.window;

### Eye movements
You can also compute a time series of absorptions and current.  There are two methods for producing the time series.  A first method relies on simulating a series of eye movements using the emCreate structure. 

    % Eye movements at a 1 ms time base
    cmosaic.integrationTime = 1e-3; cmosaic.emGenSequence(100); 
    cmosaic.compute(oi);
    cmosaic.window;

### OI sequence

A second method relies on simulating a time varying stimulus representation through the @oiSequence class.   You can use the two methods (eye movements and @oiSequence) in combination.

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

The cone absorptions transform the retinal irradiance, as represented by the optical image methods.  These are computed in a single function coneMosaic.compute(oi).  The computation is straightforward and matches the values obtained from several other methods, including ISET and the PsychToolbox (see v_Colorimetry, v_XXX).

### Controlling noise

Describe coneMosaic.noiseFlag .... which is still under discussion.

### Minor aside
We are debating whether to refer to absorptions and isomerizations separately.  Absorptions mean a photon that has been absorbed by a photopigment molecule.  An isomerization means that the absorption further led to the photochemical cascade that produces photocurrent. For now, we use only the word absorption, and we treat the failures to initiate the cascade as a scale parameter that should be part of the photogpiment quantum efficiency.  If this is a big deal to you, please consider the priorities in your life more closely.

## Computing photocurrent

The conversion from absorptions to photocurrent is managed by two types of calculations described here. 

### Biophysical Model (@osBioPhys)

The core calculation converting absorptions to current is based on  [a biophysical model](Absorptions to current) developed in the Rieke lab. That model predicts the dynamics of the photocurrent response to light and documents the light adaptation present at the level of the photoreceptors.  The general model was fit to achromatic natural scene data with simulated eye movements.

The model parameters differ depending on eccentricity.

### Linear Model (@osLinear)

The linear model is a local simulation derived from the osBioPhys model.  Given a steady background level, we calculate the impulse response to a small perturbation of the photon rate.  This defines the temporal impulse response function of the linear model.  Three impulse response functions are defined for the different cone classes because each is experiencing its own background rate.  The photocurrent during an experiment is then calculated by the cone-by-cone convolution of the absorption rate with this impulse response function.

The impulse response functions are stored in osLinear.lmsConeFilter.

### Controlling photocurent noise
