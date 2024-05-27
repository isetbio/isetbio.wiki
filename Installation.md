* Download from [the ISETCam github repository](https://github.com/iset/isetcam). 
* Download from [the ISETBIO github repository](https://github.com/isetbio/isetbio). 
Add the toolbox to your Matlab path.

ISETBIO uses methods from the following Matlab toolboxes

* [Statistics and Machine Learning Toolbox](https://www.mathworks.com/products/statistics/)
* [Image Processing Toolbox](http://www.mathworks.com/products/image/)
* [Signal Processing Toolbox](http://www.mathworks.com/products/signal/)

No specific Matlab version is recommended, but the intention is to support three years back from the latest release in a best-effort basis. The code has been fairly thoroughly tested using Matlab 2015a.

## Installation options

Using _git clone_ to download the repository on your machine is a simple way to install the toolbox and stay up-to-date. You can use _git pull_ the repository to stay up-to-date as we fix bugs and add new computations. If you find errors we should fix, or you wish to add a new function, you can make a git pull request.

Downloading a zipped copy of the distribution (see Download ZIP button on gitHub page) is a second way to obtain the code. This approach makes it harder to stay coordinated as the code evolves. 

If you are comfortable with git, and you want to develop extensively, you might fork the repository.  You can still pull from our repository to stay in sync with our developing code, and when you have suggestions about changes you can submit pull requests.

If you use the [Toolbox Toolbox](https://github.com/toolboxhub/ToolboxToolbox), just type tbUse('isetbio') at the Matlab prompt to install and configure isetbio as with the [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox) and [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox).

## Related toolboxes

* [iset3d toolbox](https://github.com/iset/iset3d/wiki).  Needed to render and calculate with three dimensional scenes.  This toolbox requires that you install [docker](https://github.com/RenderToolbox/pbrt2ISET/wiki/Installation). 
* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox). Needed to access data stored on a Cloud (AWS) storage.
* [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox). Needed to run the validation code, which downloads validation data from the Cloud site.
* [Toolbox Toolbox](https://github.com/toolboxhub/ToolboxToolbox). A package manager for Matlab. If you download and install this, then you can install and configure isetbio simply by typing tbUse('isetbio') at the Matlab prompt.
