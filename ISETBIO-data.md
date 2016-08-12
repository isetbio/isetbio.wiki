There are several types of data in the repository.  

The files of general interest are those used to experiment with the main ISETBIO code. We store these in the resources path, and we describe the organization and content of the data here.

There is another collection of files that we use for software validation (unit testing).  Those are described in the validation web page and are in the validation path on the server.

Please contact one of us if you think you would like us to add to specific files to the repository. 

## Downloading data

The repository is open so that anyone can download data from the site.  We use the [RemoteDataToolbox](https://github.com/isetbio/RemoteDataToolbox) client software to download files from the repository.  While that is an independent repository right now, we are considering placing RemoteDataToolbox within ISETBIO as a submodule.  For now, please download the [RemoteDataToolbox](https://github.com/isetbio/RemoteDataToolbox) and put it on your Matlab path.

Examples showing how to use the RemodataToolbox to download ISETBIO data are described on [its Wiki Page](https://github.com/isetbio/RemoteDataToolbox/wiki).

## Simple test data

A range of stimuli are precomputed to help develop code and create some intuitions about how the algorithm is working. These are not validation data (see below); they are simple stimuli that we find useful for code development and testing to save you time when you evaluate new algorithms.  These include very simple stimuli to full, high-dynamic, spectral radiance data of natural scenes.

Our aspirations are to have standard stimuli precomputed for these purposes:

* [Irradiance data to test absorptions]()
* [Dynamic absorption data to test outer segment]()
* [Dynamic cone mosaic responses to test RGC](RGC-test-data)

## Natural scene spectral radiance data

We have created ISETBIO spectral radiance scenes of different natural scenes, people, and targets.  These were captured using different instruments over different wavelength regions.  These scene data can be downloaded from the server using the RemoteDataToolbox functions.

**Hyperspectral** data were captured by narrowband sensors across the wavelength dimension. 

* [2002 Manchester landscapes (400 - 720 nm)](http://www.imageval.com/2002-manchester-database/)
* [2004 Manchester landscapes (400 - 720 nm)](http://www.imageval.com/manchester-2004-database/)
* [2012 Stanford High Resolution Faces (415 – 915 nm)](http://www.imageval.com/scene-database-4-faces-1-meter/)
* [2012 Stanford Low Resolution Faces (415 –  915 nm)](http://www.imageval.com/scene-database-4-faces-3-meters/)
* [2012 Stanford Landscape (415 –  915 nm)](http://www.imageval.com/scene-database-4-landscape-scenes/)
* [2012 Stanford Fruit and Vegetables (415 –  915 nm)](http://www.imageval.com/scene-database-4-fruit-and-vegetables/)

**Multispectral** data were captured by multiple broadband sensors and then processed to estimate the wavelength representation. Typically the processing involves linear models and some assumptions about likely wavelength functions.

* [2004 Stanford Faces, Fruit, Vegetables, Toys, Flowers, Color Checker (400 – 700 nm)](http://www.imageval.com/scene-database-1-400-700-nm/)
* [2008 Stanford Faces (400 – 700 nm)](http://www.imageval.com/scene-database-2-400-700-nm/)
* [2009 Stanford Fruit, Vegetables, Books, Color Targets (380 – 1068 nm)](http://www.imageval.com/scene-database-3-380-1080-nm/)

## High dynamic range scenes

We have placed HDR data collected by Feng Xiao and Jeff DiCarlo (Stanford) on the Maven server. 

* [HDR RGB data](http://52.32.77.154/repository/isetbio/resources/scenes/hdr/)

The acquisition methods are described in [this paper by Feng Xiao, Jeffrey M. DiCarlo, Peter B. Catrysse and Brian A. Wandell](http://scarlet.stanford.edu/~brian/papers/pdc/CIC10_Paper88.pdf). 

Here is a page showing [thumbnails of the images and statistical summaries](http://scarlet.stanford.edu/~brian/hdr/hdr.html).  We will update this when we get a chance.

We have these data, but they remain to be curated and uploaded.

* 2004 HDR Multispectral Images (400-700 nm): Backlight person, Person in Shadow, Stanford Memorial Church Interior (To be curated)

## Validation data

See the [validation page](https://github.com/isetbio/isetbio/wiki/ISETBIO%20Validation).