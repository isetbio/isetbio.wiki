%% Figure for fixational eye movement on the wiki page
%

%% Eye movement path superimposed on the cone mosaic

sparams.fov = .4;
stimWeights = zeros(1, 50); stimWeights(2:4) = 1;
impulse = oisCreate('impulse', 'add', stimWeights, ...
    'sceneParameters', sparams);
fovDegs = sparams.fov* 0.8;
cm = coneMosaicHex(4,'fovDegs', fovDegs);
cm.integrationTime = 1e-3;   % Secs;
eyeMovementsPerTrial = impulse.maxEyeMovementsNumGivenIntegrationTime(cm.integrationTime);

fixEM = fixationalEM();
fixEM.computeForConeMosaic(cm, eyeMovementsPerTrial, ...
    'nTrials', 5, ...
    'rSeed', 1);
emPlot(fixEM,'emMosaic','cone mosaic',cm,'visualized trial',1);

%%  Use the eye movement in a rectangular cone mosaic 

% Here is a harmonic
hparams(2) = harmonicP;
hparams(2).freq = 6;
hparams(2).GaborFlag = .2;
hparams(1) = hparams(2);
hparams(1).contrast = 0;
sparams.fov = 1;
stimWeights = ieScale(fspecial('gaussian', [1, 50], 15), 0, 1);
ois = oisCreate('harmonic', 'blend', stimWeights, ...
    'testParameters', hparams, 'sceneParameters', sparams);

% 
eyeMovementsPerTrial = ...
    ois.maxEyeMovementsNumGivenIntegrationTime(cm.integrationTime);

% Build the mosaic and show
cm = coneMosaic('fovDegs', fovDegs);
cm.integrationTime = 1e-3;   % Secs;
cm.compute(ois, ...
    'emPaths', fixEM.emPos, ...
    'seed', 1, ...
    'currentFlag', false);
cm.window;

%%
