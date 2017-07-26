The purpose of our validation code is to (a) make sure that our physical calculations are correct, and (b) to provide tools that make sure any future additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations. To achieve these goals, the ISETBIO validation scripts check the results of certain calculations against first principles (e.g., diffraction), against other code that performs the same calculations  (e.g. Psychophysics Toolbox), or against a stored version of what the routine returned at a point we were reasonably confident that it was giving the correct answer. We also run certain calculations repeatedly and check the answers against previous results that are stored on Remote Data site.

## Configuration

To run UnitTest-based validations

* Clone the [UnitTestToolbox repository](https://github.com/isetbio/UnitTestToolbox.git)
* Make sure the UnitTestToolbox location is added to your Matlab path
* Execute `ieSetIsetbioPreferencesTemplate().m`, which is found in the `$isetbioRootPath` directory. Typically, this file needs to be executed only once.

For more information see the [Validation Page](Installation and Configuration for Validation)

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
