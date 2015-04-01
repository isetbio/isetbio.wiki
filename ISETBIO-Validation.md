The ISETBIO distribution includes a set of validation scripts.  These check the results of certain calculations against first principles, against other code (primarily from the Psychophysics Toolbox) that performs the same calculations, and against stored data that records what the scripts produced at the time they were written.

To run the validations, you will need the ISETBIO distribution installed and to have the UnitTestToolbox on your Matlab path and configured.  See [installation/configuration for validation](Installation and Configuration for Validation).

Once you have ISETBIO and the UnitTestToolbox installed, you can run the full suite of validation scripts by typing ValidateAllFast at the command line.  Although this is not fast in an absolute sense (it will take some time to run them all, go get a cup of coffee or plan your next vacation while it runs), it is fast in that it does its checks against a compact hashed version of the recorded results.  This hashed dataset is included with the ISETBIO distribution.

If a validation script fails, the fast mode may not provide much information about the reason for the failure, because the hashed dataset compresses the results of multiple pieces of stored data.  There is also a ValidateAllFull, which provides more detailed output.  The full dataset, however, is a bit large to be included with the distribution.  We are working on putting it somewhere that is easily accessible, but for now you will need to write to us (cottaris@sas.upenn.edu or brainard@psych.upenn.edu) to get a copy.  We are also interested in knowing about cases where the validation scripts fail, since they work on our machines.

We publish all of the validation scripts, see [listings](ValidationResults) below.  Thus you can read through them and see what they are supposed to do, even without running them.  Although the validation scripts are not intended to be as tutorial as the ISETBIO tutorial scripts, they may also be useful as tutorial examples.

##  [Installation/configuration for validation](Installation and Configuration for Validation)
##  [ISETBIO validation scripts](ValidationResults) - List and published scripts

