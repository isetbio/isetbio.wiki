The ISETBIO distribution includes a set of validation scripts.  These check the results of certain calculations against first principles, against other code (primarily from the Psychophysics Toolbox) that performs the same calculations, and against stored data that records what the scripts produced at the time they were written.

To run the validations, you will need both the ISETBIO distribution installed and the UnitTestToolbox on your path.  The UnitTestToolbox is available on gitHub at https://

After installing ISETBIO, you can run the full suite of validation scripts by typing ValidateAllFast at the command line.  Although this is not fast in an absolute sense, it does a fast check against a hashed version of the recorded results.  This hashed dataset is included with the ISETBIO distribution.  If a validate script fails, the fast mode may not provide much information about the reason for the failure, because the hashed dataset compresses the results of multiple pieces of stored data.  There is also a ValidateAllFull, which provides more detailed output.  The full dataset, however, is a bit large to be included with the distribution.  We are working on putting it somewhere that is easily accessible, but for now you will need to write to us (cottaris@sas.upenn.edu or brainard@psych.upenn.edu) to get a copy.

The validation code 
##  [Documentation](ValidationDocumentation)
##  [Validation reports](ValidationResults)