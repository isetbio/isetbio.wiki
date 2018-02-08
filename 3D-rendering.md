Simulating three-dimensional scenes enables us to learn more about the impact of depth on image encoding and provides us with a way to create stereo images.

Three-dimensional scenes are built using [pbrt2ISET](https://github.com/RenderToolbox/pbrt2ISET/wiki) toolbox. This toolbox implements an [eye model](3d-image-formation) that ray traces through the the cornea and lens to create an optical image.  That image is then encoded by the [cone mosaic](conemosaic).

Mention the earlier more general code developed in the [RenderToolbox](https://github.com/RenderToolbox/RenderToolbox4).

Update the comments in the main Scenes text, linking to here and those places.  The text there is not adequate now.
