ISETBIO includes a large number of transformations that approximate how scene radiance is transformed into neural responses.  At this stage in the project, models of the front end (optics, inert pigments, cone transduction) are relatively mature.  Models of the bipolar and retinal ganglion cell responses are not likely to be accurate. The software is a framework for developing models of these cells, and ultimately responses along the visual pathways.

Remember about s_rgcGridNtrials.m (in rgc/tests) where we explain how to run through for multiple trials.

Links to the specific ones will be added.

Details about each of those computations can be found in the links above.  An overview of the whole process and how we handle time course and try to manage the computational efficiency is shown here.

## General strategy

We need to explain .compute and .computeForOISequence. (Maybe we don't need both.)

## Timing 

The optical image has its time base that is part of the oiSequence structure.  

The computeForOISequence method in coneMosaic handles the timing relationship between the refresh of the optical image data and the timing of the eye movements. The eye movement sequence time base is always locked to the cone integration time.  

Often, we run the coneMosaic integration time with a 1 ms time base.  The photocurrent smooths everything substantially.  The main reason to keep the time base very short is the biophysical model needs a short delta T.

The different time bases are managed in the computeForOISequence code.

In this illustration the eye movement time base is updated faster than the oiSequence time base

    %              |----- oiRefreshInterval ----|----- oiRefreshInterval ----|----- oiRefreshInterval ----|
    %      oi      |                            |                            |                            |
    %   sequence   |                            |<-----tFrameStart           |                            |
    % _____________.____________________________|           tFrameEnd------->|____________________________|
    %     eye      |          |          |          |          |          |          |          |          |
    %   movement   |          |          |-intTime->|-intTime->|-intTime->|          |          |          |
    %   sequence   |          |          |          |          |          |          |          |          |
    % ------------------------------------******xxxx|**********|**********|--------------------------------|
    %                                       p1   p2     full        full
    %                   partial absorption_/      \_partial absorption  \_ full absorption
    %


In this illustration the eye movement time base is updated slower than the oiSequence time base


    %              |            |            |            |            |            |          |          |
    %      oi      |            |            |-oiRefresh->|-oiRefresh->|-oiRefresh->|          |          |     
    %   sequence   |            |            |    ********|************|*******     |          |          |       
    % ---------------------------------------------partial-----full-----partial-------------------------------  
    %                                            absorption  absorption absorption
    %     eye      |                             |                             |                             |
    %   movement   |                             |                             |                             |
    %   sequence   |                             |<-----emStart                |                             |
    % _____________._____________________________|                emEnd------->|_____________________________|
