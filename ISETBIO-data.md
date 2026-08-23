# ISETBio data

ISETBio uses two kinds of data: retinal mosaic data (cone and midget-RGC
lattices, serialized mosaics, and pre-baked RGC circuits) needed to run
current tutorials and models, and older scene/validation data collections.

## Retinal mosaic data (current)

Cone and midget-RGC mosaic data is no longer stored in the Git repository.
It is published in the Stanford Digital Repository (SDR) as the
**isetbio-mosaics** deposit (59 files, about 1.2 GB) and downloaded
automatically the first time your code needs a given file.

```matlab
% A precomputed cone mosaic: 0.5 x 0.5 degrees at the fovea
cm = mosaicLoad([0.5 0.5], [0 0]);

% See what the deposit publishes
mosaicLoad('list');

% Pre-baked ON-midget-RGC circuits
mRGCMosaic.listPrebakedMosaics();
```

Nothing special is required to use it - loading a mosaic works the way it
always did. The first call for a given file pauses to download it; later
calls read a verified, checksummed local copy cached under
`isetbio/data/sdr/isetbio-mosaics/`. A file you generate yourself (e.g.,
with `retinalattice.generatePatch`) always takes precedence over the
downloaded copy.

The **Remote Data Toolbox** is no longer used for this data and should not
be installed for this purpose.

For deposit contents, cache layout, checksum behavior, offline mirroring,
and troubleshooting, see `docs/sdr-mosaic-data.md` in the
[isetbio repository](https://github.com/isetbio/isetbio/blob/main/docs/sdr-mosaic-data.md).

## Scene and validation data (older collections)

ISETBio and ISETCam also reference older curated collections that predate
the SDR migration:

* Hyperspectral and multispectral natural-scene radiance data (Manchester
  and Stanford scene sets)
* High-dynamic-range RGB scenes collected by Feng Xiao and Jeffrey DiCarlo

These collections still exist, but their download mechanism is being
updated along with the rest of ISETBio's data infrastructure; do not rely
on the Remote Data Toolbox to fetch them. If you need one of these
collections, check the current
[ISETCam](https://github.com/ISET/isetcam) project for its supported data
path, or contact the maintainers.

Validation (ground-truth test) data is described with the current test
runners; see [Validation](Validation).
