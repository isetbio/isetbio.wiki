A sequence of computational steps transforms from the scene to the 

 * retinal image
 * cone absorptions
 * cone photocurrent
 * bipolars 
 * retinal ganglion cells

Links to the specific ones will be added.

Details about each of those computations can be found in the links above.  An overview of the whole process and how we handle time course and try to manage the computational efficiency is shown here.

## General strategy

## Timing 

     
    % SCENARIO  
    %     eye      |                             |                             |                             |
    %   movement   |                             |                             |                             |
    %   sequence   |                             |<-----emStart                |                             |
    % _____________._____________________________|                emEnd------->|_____________________________|
    %              |            |            |            |            |            |          |          |
    %      oi      |            |            |-oiRefresh->|-oiRefresh->|-oiRefresh->|          |          |     
    %   sequence   |            |            |    ********|************|*******     |          |          |       
    % ---------------------------------------------partial-----full-----partial-------------------------------  
    %                                            absorption  absorption absorption
%
