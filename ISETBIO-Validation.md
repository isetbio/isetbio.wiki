## Introduction

The purpose of our validation code is to (a) make sure that our physical calculations are correct, and (b) to provide tools that make sure any future additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations. To achieve these goals, the ISETBIO validation scripts check the results of certain calculations against first principles (e.g., diffraction), against other code that performs the same calculations  (Psychophysics Toolbox). We also run certain calculations repeatedly and check the answers against previous results that are stored on Remote Data site.

## Configuration

To run UnitTest-based validations, users need to:
* clone the UnitTestToolbox repository, located at https://github.com/isetbio/UnitTestToolbox.git
* make sure that the UnitTestToolbox location is added to Matlab's path.

Before running any UnitTest-based validations, users need to execute the `ieSetIsetbioPreferencesTemplate().m` file, which is found in the `$isetbioRootPath` directory. Typically, this file needs to be executed only once.

Pull in material from the link, and get rid of that page.

1. Install the [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox)
2. Run

For more information see the [Validation Page](Installation and Configuration for Validation)

## Running validation tests

Once you have ISETBIO and the UnitTestToolbox on your path, you can run the full validation suite with the script 

    ieValidateFastAll

Although this is not fast in an absolute sense (it will take some time to run them all, go get a cup of coffee or plan your next vacation while it runs).  But the script is fast in that it does its checks against a compact (hashed) version of the ground truth results.  The hashed ground truth data are included as part of the ISETBIO distribution.

To run specific scripts, use 

    ieValidateFullOne

All the validations

    ieValidateFullOne

Finally, a very few people may want to examine every bit of the validation code and data.  For this purpose, there are scripts that provide more detailed output.  

    ieValidateFullAll
    ieValidateFullOne

The full dataset is too large to be included with the distribution and are stored on the Remote Data site.

If you would like to read through the current validation scripts, please click on the [ISETBIO wiki page validation listings](ValidationResults).  You can read through the scripts to see what we check. The validation scripts contain some useful tutorial material, but remember they are not intended to be as tutorial as the ISETBIO tutorial scripts.

##  [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki)
Test stimuli for validation are stored on the Amazon machine that we communicate with using the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki).

The validation stimuli and how the were computed and stored are described on [this page](validation stimuli).

##  [Validation script listings](ValidationResults)
