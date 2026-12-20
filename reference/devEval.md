# Opens a new graphics device, evaluate (graphing) code, and closes device

Opens a new graphics device, evaluate (graphing) code, and closes
device.

## Usage

``` r
devEval(type=getOption("device"), expr, initially=NULL, finally=NULL,
  envir=parent.frame(), name=NULL, tags=NULL, sep=getDevOption(type, "sep",
  default = ","), ..., ext=NULL, filename=NULL, path=getDevOption(type, "path",
  default = "figures"), rootPath=getDevOption(type, "rootPath", default = NULL),
  field=getDevOption(type, name = "field"), onIncomplete=c("remove", "rename", "keep"),
  force=getDevOption(type, "force", default = TRUE), which=dev.cur(), .exprAsIs=FALSE,
  .allowUnknownArgs=FALSE)
```

## Arguments

- type:

  Specifies the type of graphics device to be used. The device is
  created and opened using
  [`devNew`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)().
  Multiple types may be specified.

- expr:

  The [`expression`](https://rdrr.io/r/base/expression.html) of graphing
  commands to be evaluated.

- initially, finally:

  Optional [`expression`](https://rdrr.io/r/base/expression.html):s to
  be evaluated before and after `expr`. If `type` specifies multiple
  devices, these optional
  [`expression`](https://rdrr.io/r/base/expression.html):s are only
  evaluated ones.

- envir:

  The [`environment`](https://rdrr.io/r/base/environment.html) where
  `expr` should be evaluated.

- name, tags, sep:

  The fullname name of the image is specified as the name with optional
  `sep`-separated tags appended. If `name` is not specified, the default
  is `getDevOption(type, "name", default="Rplot")`, which can be set via
  [`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)(),
  e.g. `devOptions("*", name="plot")`. The option value may also be a
  function (without arguments) that returns the name, e.g. one based on
  the current date and time.

- ext:

  The filename extension of the image file generated, if any. By
  default, it is inferred from argument `type`.

- ...:

  Additional arguments passed to
  [`devNew`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)().

- filename:

  The filename of the image saved, if any. By default, it is composed of
  arguments `name`, `tags`, `sep`, and `ext`. See also below.

- path:

  The directory where then image should be saved, if any.

- rootPath:

  An optional root directory that `path` is relative to. The image file
  is written to `file.path(rootPath, path)`, but the pathname of the
  returned product remains relative to `rootPath`, i.e. it is
  `file.path(path, filename)`. This is useful when the image should be
  referred to by a relative URL, e.g. images in a Shiny app's `www/`
  directory.

- field:

  An optional [`character`](https://rdrr.io/r/base/character.html)
  string specifying a specific field of the named result
  [`list`](https://rdrr.io/r/base/list.html) to be returned.

- onIncomplete:

  A [`character`](https://rdrr.io/r/base/character.html) string
  specifying what to do with an image file that was incompletely
  generated due to an interrupt or an error.

- force:

  If [`TRUE`](https://rdrr.io/r/base/logical.html), and the image file
  already exists, then it is overwritten, otherwise not.

- which:

  A [`vector`](https://rdrr.io/r/base/vector.html) of devices to be
  copied. Only applied if argument `expr` is missing.

- .exprAsIs, .allowUnknownArgs:

  (Internal use only).

## Value

Returns a
[`DevEvalFileProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalFileProduct.md)
if the device generated an image file, otherwise an
[`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md).
If argument `field` is given, then the field of the
[`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md)
is returned instead. *Note that the default return value may be changed
in future releases.*

## Generated image file

If created, the generated image file is saved in the directory specified
by argument `path` with a filename consisting of the `name` followed by
optional comma-separated `tags` and a filename extension given by
argument `ext`.

By default, the image file is only created if the `expr` is evaluated
completely. If it is, for instance, interrupted by the user or due to an
error, then any incomplete/blank image file that was created will be
removed. This behavior can be turned of using argument `onIncomplete`.

## Author

Henrik Bengtsson

## See also

To change default device parameters such as the width or the height,
[`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)().
[`devNew`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)().

## Examples

``` r
# Plot to PNG using one whatever PNG device driver is available
res <- devEval("{png}", name="MyPlot", tags=c("10", "rnd"), aspectRatio=0.7, {
  plot(1:10)
})
print(res$pathname)
#> [1] "../../../../RtmpevinxS/figures/MyPlot,10,rnd.png"
# [1] "figures/MyPlot,10,rnd.png"

str(res$dataURI)
#>  chr "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAeAAAAFQCAMAAABQwF3SAAAABlBMVEUAAAD///+l2Z/dAAAFqElEQVR4nO3cgVLbM"| __truncated__
# chr "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAeAA..."

## Plot to PDF using grDevices::pdf()
res <- devEval("pdf", name="MyPlot", tags=c("10", "rnd"), aspectRatio=0.7, {
  plot(1:10)
})
print(res$pathname)
#> [1] "../../../../RtmpevinxS/figures/MyPlot,10,rnd.pdf"
# [1] "figures/MyPlot,10,rnd.pdf"


## Plot to EPS using R.devices::eps()
res <- devEval("eps", name="MyPlot", tags=c("10", "rnd"), aspectRatio=0.7, {
  plot(1:10)
})
print(res$pathname)
#> [1] "../../../../RtmpevinxS/figures/MyPlot,10,rnd.eps"
# [1] "figures/MyPlot,10,rnd.eps"
```
