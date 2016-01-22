PROPOSAL FOR IR/MOSAIC STRUCTURE  JG/BW

Our plan for the ganglion cell mosaics of the inner retina includes these classes.

1.  An inner retina object that defines a few parameters and serves as a container to hold multiple types of retinal ganglion cell mosaics.

2.  A base class of a ganglion cell mosaic that can create subclasses of ganglion cells of different types (e.g., parasol) and associated computational model (e.g., LN, coupled-GLM).

The class creation and interactions would look something like this, where ir means inner retina and msc means mosaic.
Rough code look is:

    ir = innerRetina;  % Create the object with default parameters

    % Create a mosaic with a computational method. 

    ir.mosaicCreate('parasol','LN');
    ir.mosaicCreate('midget','coupled-GLM');

The mosaic will be attached to the inner retina object so that ir.mosaic{1} will be the relevant mosaic object.

The stimulus can be of several types, from a dynamic scene or potentially a outer segment response structure.
To compute at the inner retina level, we will loop over the mosaics

    ir.compute(stimulus);
    % This would just be
    for ii=1:length(ir.mosaics)
      mosaics{ii}.compute(stimulus);
    end

To see the results of the computation we place the outputs in the individual mosaics.  
So the PSTH of the ith mosaic could be a method such as 

    ir.psth(ii);

