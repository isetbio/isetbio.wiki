
Shorten -

At this point in the development cycles, we spend more time writing scripts to validate our code than we spend creating new code.  The purpose of the testing is to (a) make sure that our physical calculations are correct, and (b) to provide tools that make sure any future additions or changes to the code do not introduce errors or (even worse) inaccuracies in existing calculations.

The ISETBIO validation scripts check the results of certain calculations against first principles (e.g., diffraction), against other code that performs the same calculations  (Psychophysics Toolbox), and against stored data that records what the scripts produced at the time they were written.

Some users will want to see examine our validation scripts, or even contribute new validation tests. Here we describe what you need to do to run the existing validations.

If you would simply like to read through the current validation scripts, please click on the [ISETBIO wiki page validation listings](ValidationResults).  You can read through the scripts to see what we check. The validation scripts contain some useful tutorial material, but remember they are not intended to be as tutorial as the ISETBIO tutorial scripts.

To run the validation scripts you will need the UnitTestToolbox on your Matlab path and configured.  See [installation/configuration for validation](Installation and Configuration for Validation). Once you have ISETBIO and the UnitTestToolbox on your path, you can run the full validation suite with the script 

 * ValidateAllFast 

Although this is not fast in an absolute sense (it will take some time to run them all, go get a cup of coffee or plan your next vacation while it runs).  But the script is fast in that it does its checks against a compact (hashed) version of the ground truth results.  The hashed ground truth data are included as part of the ISETBIO distribution.

Finally, a very few people may want to examine every bit of the validation code and data.  For these people, there is a ValidateAllFull, which provides more detailed output.  The full dataset is too large to be included with the distribution.  We are working on putting it somewhere that is easily accessible, but for now you will need to write to us (cottaris@sas.upenn.edu or brainard@psych.upenn.edu) to get a copy.  We are very interested to hear about cases where the validation scripts fail, since they work on our machines.

##  [Configuration](Installation and Configuration for Validation)

Pull in material from the link, and get rid of that page.

1. Install the [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox)
2. Run

    ieSetXXXXX

## Running the validation tests

One at a time

    ieValidateFastOne
    ieValidateFullOne

All the validations

    ieValidateFullOne
    ieValidateFullAll

##  [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki)
Test stimuli for validation are stored on the Amazon machine that we communicate with using the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox/wiki).

The validation stimuli and how the were computed and stored are described on [this page](validation stimuli).

##  [Validation script listings](ValidationResults)
