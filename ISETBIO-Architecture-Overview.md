This page will, we hope, eventually describe the architecture of ISETBIO.  It is currently a work in progress, as we are thinking through the architecture as we develop the code.

The basic principle of the architecture is that we have implemented a set of objects that capture the information available for vision at various stages of processing.  These start external to the organism, with an object that describes a visual scene.  They then progress into the visual system, with objects that describe the retinal image, the photoreceptor isomerizations in response to the retinal image, the current resulting from the isomerizations, etc.

Our original implementation of objects is in terms of structs and associated methods, but without actually using the support for classes in Matlab.  We are currently exploring using Matlab classes, and for a while things may be mixed between various modes of programming style.  But the basic principle is object oriented, with access to data and computations implemented via methods that act on encapsulated data.

#####[Architecture vision](ISETBIO Architecture Vision) - Where we might go in the near term
#####[Object documentation, 2014-15](ISETBIO Internals) - Overview of key objects as ofsummer 2015
