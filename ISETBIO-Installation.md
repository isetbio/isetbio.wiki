Installing ISETBIO is easy.  Download the [ISETBIO distribution](https://github.com/isetbio/isetbio) and add it to your Matlab path.

Note that ISETBIO depends on the Matlab [Signal Processing Toolbox](http://www.mathworks.com/products/signal/), [Image Processing Toolbox](http://www.mathworks.com/products/image/) and [Statistics and Machine Learning Toolbox](https://www.mathworks.com/products/statistics/).  You must have these toolboxes installed in addition to the base Matlab.

## ISETBIO

The best way to download the distribution is to clone the repository on your machine using git.  This way, you can make pull requests and stay up-to-date as we fix bugs and add new computations. If you are interested in developing new tools and contributing them, you might choose to fork the repository.  You can still easily update your version and stay in sync with our developing code, and when you have suggestions about changes  you can send us a pull request.

Alternatively, you can download a zipped copy of the distribution (see Download ZIP button on gitHub page). 

Once you have added ISETBIO to your Matlab path, try running the tutorial script t_sceneIntroduction. If your path is set up correctly, the script should run without crashing.  The output we obtain from this script and other tutorials can be found at [ISETBIO tutorials](Tutorials Overview).  We suggest that you try working your way through several of the [ISETBIO tutorials](Tutorials Overview) to get the idea of how the code is organized.

Another way to learn about the code is to run the validation scripts.  We validate an installation by running our suite [validation scripts](ISETBIO Validation).  Running the validation code requires some additional configuration that is explained on the [validation page](ISETBIO Validation).

## Related toolboxes

We use the following Matlab toolboxes

* Statistics Toolbox
* Image Toolbox
* Signal Processing Toolbox

Certain ISETBIO functionality relies on two related toolboxes.  If you wish to use the data we have stored on a Cloud (AWS) storage, you will need the Remote Data Toolbox.  We probably use JSONLAB in there somewhere.

* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox)
* [JSONNLAB](https://github.com/fangq/jsonlab.git)



