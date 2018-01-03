The validation code is used to make sure

* the physical calculations are correct, and 
* additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations. 

To achieve these goals, the ISETBIO validation functions (ieValid*) check certain calculations against first principles (e.g., diffraction) and against independent code that performs the same calculations (e.g. Psychophysics Toolbox). 

We also check the results of certain calculations with respect to previous runs of that calculation.  The previous runs are stored on the Remote Data site. We store such results when we believe the routine is functioning correctly.

## Configuration

To run UnitTest-based validations

* Clone the [UnitTestToolbox repository](https://github.com/isetbio/UnitTestToolbox.git)
* Make sure the UnitTestToolbox location is added to your Matlab path
* Modify and execute `ieValidatePreferences.m` in the `validation` sub-directory. 
  * Typically, this file needs to be executed only once.
  * The settings (paths) may need to be adjusted for you; but often not 

## Running validation tests

Once you have ISETBIO and the UnitTestToolbox on your path, you can run the full validation suite with the script 

    ieValidateFullAll

This will take some time to run (go get a cup of coffee or plan your next vacation while it completes).

To run specific scripts, use 

    ieValidateFullOne

This will provide a menu of the available scripts and allow you to select one to run.

The full dataset is too large to be included with the distribution and are stored on the Remote Data site.

##  Remote Data 

Test stimuli for validation are stored on the Amazon machine that we communicate with using the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki). To read about the validation stimuli and how they were computed visit the [ISETBIO data page](ISETBIO-data).

## Validation scripts

To read through the current validation scripts, click on the [ISETBIO wiki page validation listings](ValidationResults).  Although these validation scripts contain some useful tutorial material, please remember they are not as tutorial as the ISETBIO tutorial scripts.
