We maintain two types of data in the repository.  One set of data comprise files that we use to test the integrity of the code.  These are in a directory called validation.

The data we focus on here are used for scientific analysis and testing.  We call these resources, and we describe the organization and content of the data here.

The repository is open so that anyone can download data from the site.


To upload to the site requires permission.  Please contact one of us if you think you have something you would like to add to the repository.

## Natural scene spectral radiance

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

To download 

## High dynamic range scenes

We have placed HDR data collected by Feng Xiao and Jeff DiCarlo (Stanford) on the Maven server. 

* [HDR RGB data](http://52.32.77.154/repository/isetbio/resources/scenes/hdr/)

The acquisition methods are described in [this paper by Feng Xiao, Jeffrey M. DiCarlo, Peter B. Catrysse and Brian A. Wandell](http://scarlet.stanford.edu/~brian/papers/pdc/CIC10_Paper88.pdf). 

Here is a page showing [thumbnails of the images and statistical summaries](http://scarlet.stanford.edu/~brian/hdr/hdr.html).  We will update this when we get a chance.

We have these data, but they remain to be curated and uploaded.

* 2004 HDR Multispectral Images (400-700 nm): Backlight person, Person in Shadow, Stanford Memorial Church Interior (To be curated)

## Testing stimuli

We precomputed a range of stimuli that are used for simple testing protocols.  These stimuli are useful when you are developing code and want to create some intuitions about how you the algorithm is working and whether the code makes sense.

* Moving bars
* Large field gratings
* White noise
* Gabor patches
* Intensity ramp
* Resolution targets (E)
* Natural scene examples with eye movements

## Validation files


See the validation page.
