The validation code is used to make sure
* the physical calculations are correct, and 
* additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations. 

To achieve these goals, the ISETBIO validation functions (ieValid*) check certain calculations against first principles (e.g., diffraction) and against independent code that performs the same calculations (e.g. Psychophysics Toolbox). We also perform regression testing to compare current and previous outputs that are stored on the Remote Data site.

## Configuration

###  Remote Data Toolbox

* Clone the [RemoteDataToolbox repository](https://github.com/isetbio/RemoteDataToolbox/wiki), and add it to your Matlab path.

The full validation dataset is too large to include with the distribution in GitHub.  So, we store the dataset on the Remote Data site. Test stimuli for validation are stored on an Amazon machine that we address with the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki). To read about the validation stimuli and how they were computed visit the [ISETBIO data page](ISETBIO-data).

You can test that the RemoteDataToolbox is properly installed by running
     
    rd = RdtClient('isetbio');
    rd.openBrowser

###  Unit Test Toolbox

* Clone the [UnitTestToolbox repository](https://github.com/isetbio/UnitTestToolbox.git), and add it to your Matlab path
* Modify and execute `ieValidatePreferences.m` in the validation sub-directory. 
  * The settings (paths) in ieValidatePreferences may need to be adjusted; but often not 
  * Typically, ieValidatePreferences only needs to be executed once.


## Running validation tests

To can run the core full validation suite you can invoke

    ieValidateFullAll

This takes a few minutes (5-10 min) to run. Perhaps you would enjoy a cup of coffee or some time to plan your next vacation while it completes.

If one of the scripts fails and you would like to explore why, you can run  

    ieValidateFullOne

This routine prints a list of the validation scripts and asks you to select one.  You can set a break point within that script to debug the problem.



