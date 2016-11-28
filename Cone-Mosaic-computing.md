The cone mosaic class incorporates the parameters and methods for transforming the optical image (retinal irradiance) into cone absorptions and cone photocurrent.  A simple example of computing a snapshot is this:

    % Snapshot at a 50 ms integration time, no eye movements
    scene = sceneCreate('radial lines');
    fov = 0.5; scene = sceneSet(scene,'fov',fov);
    oi = oiCreate('human');  oi = oiCompute(oi,scene);
    cmosaic = coneMosaic; cmosaic.setSizeToFOV(fov); cmosaic.compute(oi);
    cmosaic.window;

You can also compute a time series of absorptions and current.  There are two methods for producing the time series.  A first method relies on simulating a series of eye movements using the emCreate structure. 

    % Eye movements at a 1 ms time base
    cmosaic.integrationTime = 1e-3; cmosaic.emGenSequence(100); 
    cmosaic.compute(oi);
    cmosaic.window;

A second method relies on simulating a time varying stimulus representation through the @oiSequence class.   You can use the two methods (eye movements and @oiSequence) in combination.

## Computing absorptions

The cone absorptions transform the retinal irradiance, as represented by the optical image methods.  These are computed in a single function coneMosaic.compute(oi).  The computation is straightforward and matches the values obtained from several other methods, including ISET and the PsychToolbox (see v_Colorimetry, v_XXX).

#### Minor aside
We are debating whether to refer to absorptions and isomerizations separately.  Absorptions mean a photon that has been absorbed by a photopigment molecule.  An isomerization means that the absorption further led to the photochemical cascade that produces photocurrent. For now, we use only the word absorption, and we treat the failures to initiate the cascade as a scale parameter that should be part of the photogpiment quantum efficiency.  If this is a big deal to you, please consider the priorities in your life more closely.

## Computing photocurrent

### Biophysical Model

### Linear Model


