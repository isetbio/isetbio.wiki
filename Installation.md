* Download the [ISETCam toolbox](https://github.com/iset/isetcam). 
* Download the [ISETBIO toolbox](https://github.com/isetbio/isetbio). 

Add both toolboxes to your Matlab path.

ISETBIO uses methods from the following Matlab toolboxes

* [Statistics and Machine Learning Toolbox](https://www.mathworks.com/products/statistics/)
* [Image Processing Toolbox](http://www.mathworks.com/products/image/)
* [Signal Processing Toolbox](http://www.mathworks.com/products/signal/)

No specific Matlab version is recommended, but the intention is to support three years back from the latest release in a best-effort basis. 

To check that you have installed the repositories, try running one of the tutorials (e.g., t_sceneIntroduction, or the LiveScript t_oiIntroduction).

## Installation options

We have found the [GitHub Desktop applications](https://desktop.github.com/) to be a very effective method for downloading and managing GitHub repositories.  Some of us like using [Git-Tower](https://www.git-tower.com/)

For those of you who prefer using the command line interface:

Using _git clone_ to download the repository on your machine is a simple way to install the toolbox and stay up-to-date. You can use _git pull_ the repository to stay up-to-date as we fix bugs and add new computations. If you find errors we should fix, or you wish to add a new function, you can make a git pull request.

Downloading a zipped copy of the distribution (see Download ZIP button on gitHub page) is a second way to obtain the code. This approach makes it harder to stay coordinated as the code evolves. 

If you are comfortable with git, and you want to develop extensively, you might fork the repository.  You can still pull from our repository to stay in sync with our developing code, and when you have suggestions about changes you can submit pull requests.

## Related toolboxes

* [ISETValidate toolbox](https://github.com/ISET/isetvalidate) - Many functions and methods to numerically check the code, including unit,  system and regression tests.
* [Unit Test Toolbox](https://github.com/isetbio/UnitTestToolbox). Needed to run the validation code, which downloads validation data from the Cloud site.
* [Example Test Toolbox](https://github.com/isetbio/ExampleTestToolbox) - Along with code in ISETValidate, you can examine and run the examples embedded in the functions.
* [iset3d toolbox](https://github.com/iset/iset3d/wiki).  A toolbox used to render and calculate with three dimensional scenes.  This toolbox requires that you install [docker](https://github.com/RenderToolbox/pbrt2ISET/wiki/Installation). Configuring for 3D rendering requires more complex hardware and data management configuration.
* [Toolbox Toolbox](https://github.com/toolboxhub/ToolboxToolbox). A package manager for Matlab. If you download and install this, then you can install and configure isetbio simply by typing tbUse('isetbio') at the Matlab prompt.

## Deprecated toolboxes
* [Remote Data Toolbox](https://github.com/isetbio/RemoteDataToolbox). Needed to access data stored on a Cloud (AWS) storage.
