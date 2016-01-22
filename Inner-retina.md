PROPOSAL FOR Inner Retina/MOSAIC STRUCTURE  JG/BW

Our plan for the ganglion cell mosaics of the inner retina includes writing these Matlab classes.

1.  An inner retina object that defines a few parameters and serves as a container to hold multiple types of retinal ganglion cell mosaics.

2.  A base class of a ganglion cell mosaic along with several subclasses of ganglion cells representing different types (e.g., parasol) and different computational model (e.g., LN, coupled-GLM).

The class creation and interactions would look something like this.

    ir = innerRetina;  % Create the object with default parameters

    % Create a mosaic with a computational method. 
    ir.mosaicCreate('parasol','LN');
    ir.mosaicCreate('midget','coupled-GLM');

The mosaic will be attached to the inner retina object so that ir.mosaic{1} will be a mosaic.

The stimulus can be of several types, from a dynamic scene or an outer segment response structure.
The compute method implemented at the inner retina level will simply be a loop over the compute methods of the mosaics 

    ir.compute(stimulus);
    % This would just be
    for ii=1:length(ir.mosaics)
      mosaics{ii}.compute(stimulus);
    end

To retrieve and visualize the results we place the outputs in the individual mosaics, possibly in mosaics{ii}.Results.  For example, we might visualize the PSTH of the ith mosaic could be a method such as 

    ir.psth(ii);

