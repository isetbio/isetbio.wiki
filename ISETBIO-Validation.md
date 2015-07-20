At this point in the development cycles, we spend about as much time writing scripts to validate our code as we spend creating new code.  The code testing is very important to us to make sure that our physical calculations are correct, and further to make sure that any additions or changes to the code do not errors or (even worse) inaccuracies in existing calculations.

The ISETBIO validation scripts check the results of certain calculations against first principles (e.g., diffraction), against other code that performs the same calculations  (Psychophysics Toolbox), and against stored data that records what the scripts produced at the time they were written.

While we are constantly running these validations, most users will not be changing the core code and thus will not need to run them.  Some users will want to see what we are doing and may wish to contribute new validation tests. Here we describe what you need to do to run the validations.

If you would simply like to see what validations we are done, note that we publish all of the validation scripts [listings](ValidationResults).  Thus you can read through them and see what they are supposed to do, even without running them.  Although the validation scripts are not intended to be as tutorial as the ISETBIO tutorial scripts, they may also be useful as tutorial examples.

If you would like to run the validations, and try adding some of you rown, you will need the ISETBIO distribution installed and to have the UnitTestToolbox on your Matlab path and configured.  See [installation/configuration for validation](Installation and Configuration for Validation).

Once you have ISETBIO and the UnitTestToolbox installed, you can run the full suite of validation scripts by typing ValidateAllFast at the command line.  Although this is not fast in an absolute sense (it will take some time to run them all, go get a cup of coffee or plan your next vacation while it runs), it is fast in that it does its checks against a compact hashed version of the recorded results.  This hashed dataset is included with the ISETBIO distribution.

If a validation script fails, the fast mode may not provide much information about the reason for the failure, because the hashed dataset compresses the results of multiple pieces of stored data.  There is also a ValidateAllFull, which provides more detailed output.  The full dataset, however, is a bit large to be included with the distribution.  We are working on putting it somewhere that is easily accessible, but for now you will need to write to us (cottaris@sas.upenn.edu or brainard@psych.upenn.edu) to get a copy.  We are very interested to hear about cases where the validation scripts fail, since they work on our machines.

##  [Installation/configuration for validation](Installation and Configuration for Validation)
##  [Validation script listings](ValidationResults)

