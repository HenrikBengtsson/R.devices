# R.devices: Unified Handling of Graphics Devices

The R.devices package provides a unified way to create plots and image
files, regardless of output format (EPS, PDF, PNG, SVG, TIFF, WMF,
etc.). Switching format requires minimal changes in your code, and
default device options, scales, and aspect ratios are controlled in the
same way across all device types. It is ideal for large-scale batch
processing, because it never leaves open graphics devices or incomplete
image files behind, even on errors or user interrupts.

## Example

Plot to a PNG file (`figures/foo.png`), and make sure the device is
closed afterward, even if the plot code fails:

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`R.devices`](https://henrikbengtsson.github.io/R.devices/)`)`\
[`toPNG`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)`(``"foo"``, path ``=`` ``"figures"``, aspectRatio ``=`` ``0.7``, ``{`\
`  `[`plot`](https://rdrr.io/r/graphics/plot.default.html)`(``1``:``10``)`\
`}``)`

To get a PDF instead, use
[`toPDF()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
or specify the format by name:

\
[`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"png"``, ``"pdf"``)``, name ``=`` ``"foo"``, path ``=`` ``"figures"``, ``{`\
`  `[`plot`](https://rdrr.io/r/graphics/plot.default.html)`(``1``:``10``)`\
`}``)`

Default device options can be set once, and apply to all devices of that
type:

\
[`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)`(``"png"``, width ``=`` ``480``, height ``=`` ``480``)`

## Installation

R package R.devices is available on
[CRAN](https://cran.r-project.org/package=R.devices) and can be
installed in R as:

\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"R.devices"``)`

### Pre-release version

To install the pre-release version that is available in Git branch
`develop` on GitHub, use:

\
`remotes``::`[`install_github`](https://remotes.r-lib.org/reference/install_github.html)`(``"HenrikBengtsson/R.devices"``, ref``=``"develop"``)`

This will install the package from source.
