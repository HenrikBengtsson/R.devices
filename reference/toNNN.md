# Methods for creating image files of a specific format

Methods for creating image files of a specific format.

## Usage

    toBMP(name, ...)
       toPDF(name, ...)
       toPNG(name, ...)
       toSVG(name, ...)
       toTIFF(name, ...)
       toEMF(name, ..., ext="emf")
       toWMF(name, ..., ext="wmf")

       toFavicon(..., name="favicon", ext="png",
                 field=getDevOption("favicon", "field", default="htmlscript"))

       <!-- % Interactive/screen devices -->
       toDefault(name, ...)
       toQuartz(name, ...)
       toX11(name, ...)
       toWindows(name, ...)

       <!-- % Interactive/screen devices from other packages -->
       toCairoWin(name, ...)
       toCairoX11(name, ...)
       <!-- %% toJavaGD(name, ...) -->

       <!-- % Interactive/screen device for RStudio -->
       toRStudioGD(name, ..., .allowUnknownArgs = TRUE)

## Arguments

- name:

  A [`character`](https://rdrr.io/r/base/character.html) string
  specifying the name of the image file.

- ..., .allowUnknownArgs:

  Additional arguments passed to
  [`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)(),
  e.g. `tags` and `aspectRatio`.

- ext, field:

  Passed to
  [`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)().

## Value

Returns by default the
[`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md).
For `toFavicon()` the default return value is a
[`character`](https://rdrr.io/r/base/character.html) string.

## Windows Metafile Format

Both `toEMF()` and `toWMF()` use the exact same graphics device
(`win.metafile()`) and settings. They only differ by filename extension.
The `win.metafile()` device function exists on Windows only; see the
grDevices package for more details.

## Author

Henrik Bengtsson

## See also

These functions are wrappers for
[`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)().
See
[`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)()
to change the default dimensions for a specific device type.
