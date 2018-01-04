The validation code is used to make sure

* the physical calculations are correct, and 
* additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations. 

To achieve these goals, the ISETBIO validation functions (ieValid*) check certain calculations against first principles (e.g., diffraction) and against independent code that performs the same calculations (e.g. Psychophysics Toolbox). 

We also check the results of certain calculations with respect to previous runs of that calculation.  The previous runs are stored on the Remote Data site. We store such results when we believe the routine is functioning correctly.

## Configuration

To run UnitTest-based validations

* Clone the [RemoteDataToolbox repository](https://github.com/isetbio/RemoteDataToolbox/wiki), and add it to your Matlab path.  Check the installation using
```
rd = RdtClient('isetbio');
rd.openBrowser
```

* Clone the [UnitTestToolbox repository](https://github.com/isetbio/UnitTestToolbox.git), and add it to your Matlab path
* Modify and execute `ieValidatePreferences.m` in the validation sub-directory. 
  * The settings (paths) in ieValidatePreferences may need to be adjusted; but often not 
  * Typically, ieValidatePreferences only needs to be executed once.

## Running validation tests

With ISETBIO and the UnitTestToolbox on your path, you can run the full validation suite with the script 

    ieValidateFullAll

This can take some time (10 min) to run. Perhaps you would enjoy a cup of coffee or some time to plan your next vacation while it completes.

To run individual validation scripts, use 

    ieValidateFullOne

This routine lists the available validation scripts and asks you to select one to run.  If you are debugging an issue, you can set a break point within that validation script and use this function to track the error.

The full validation dataset is too large to include with the distribution in GitHub.  So, we store the dataset on the Remote Data site.

##  Remote Data 

Test stimuli for validation are stored on the Amazon machine that we communicate with using the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki). To read about the validation stimuli and how they were computed visit the [ISETBIO data page](ISETBIO-data).

## Validation scripts

To read through the current validation scripts, click on the [ISETBIO wiki page validation listings](ValidationResults).  Although these validation scripts contain some useful tutorial material, please remember they are not as tutorial as the ISETBIO tutorial scripts.
