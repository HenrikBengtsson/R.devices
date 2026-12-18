# Captures a plot such that it can be redrawn later/elsewhere

Captures a plot such that it can be redrawn later/elsewhere.

*This feature is only supported in R (\>= 3.3.0).*

## Usage

``` r
capturePlot(expr, envir=parent.frame(), type=nulldev, ...)
```

## Arguments

- expr:

  The [`expression`](https://rdrr.io/r/base/expression.html) of graphing
  commands to be evaluated.

- envir:

  The [`environment`](https://rdrr.io/r/base/environment.html) where
  `expr` should be evaluated.

- type:

  The type of graphics device used in the background. The choice should
  not matter since the result should be identical regardless. All
  graphics is captured but any output is also voided by sending the
  output to a "null" file.

- ...:

  Additional arguments passed to the graphics device.

## Value

Returns a `recordedplot` object, which can be
[`replayPlot()`](https://rdrr.io/r/grDevices/recordplot.html):ed. If
replayed in an interactive session, the plot is displayed in a new
window. For conveniency, the object is also replayed when
[`print()`](https://rdrr.io/r/base/print.html):ed.

## Details

Note that plot dimensions/aspect ratios are not recorded. This means
that one does not have to worry about those when recording the plot.
Instead, they are specified when setting up the graphics device(s) in
which the recorded plot is replayed (see example).

## Replaying / replotting on a different architecture

In order to replay a `recordedplot` object, it has to be replayed on an
architecture that is compatible with the one who created the object. If
this is not the case, then
[`replayPlot()`](https://rdrr.io/r/grDevices/recordplot.html) will
generate an *Incompatible graphics state* error. The
[`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
function of this package tries to coerce between different
architectures, such that one can replay across architectures using
`replayPlot(as.architectures(g))`. For convenience, the recorded plot
returned by `capturePlot()` is automatically coerced when
[`print()`](https://rdrr.io/r/base/print.html):ed.

## Author

Henrik Bengtsson

## See also

Internally [`recordPlot()`](https://rdrr.io/r/grDevices/recordplot.html)
is used.

## References

\[1\] Paul Murrell et al., *Recording and Replaying the Graphics Engine
Display List*, December 2015.
<https://stattech.wordpress.fos.auckland.ac.nz/2015/12/21/2015-07-recording-and-replaying-the-graphics-engine-display-list/>\

## Examples

``` r
if (getRversion() >= "3.3.0") {
oopts <- R.devices::devOptions("*", path=file.path(tempdir(), "figures"))

g <- capturePlot({
  plot(1:10)
})

## Display
print(g)

## Display with a 2/3 height-to-width aspect ratio
toDefault(aspectRatio=2/3, { print(g) })

## Redraw to many output formats using whatever PNG, EPS, and PDF
## device outputs available
devEval(c("{png}", "{eps}", "{pdf}"), aspectRatio=2/3, print(g))

R.devices::devOptions("*", path=oopts$path)
} ## if (getRversion() >= "3.3.0")

#> Error in if (ext == "nulldev") {    pathname <- nullfile()} else {    if (is.null(filename)) {        filename <- sprintf("%s.%s", fullname, ext)    }    if (length(rootPath) > 0L && !is.na(rootPath) && nzchar(rootPath)) {        rootPath <- Arguments$getCharacter(rootPath, length = c(1L,             1L))        fullpath <- if (is.null(path) || !nzchar(path))             rootPath        else file.path(rootPath, path)        pathname <- Arguments$getWritablePathname(filename, path = fullpath)        pathnameProduct <- if (is.null(path) || !nzchar(path))             filename        else file.path(path, filename)    }    else {        rootPath <- NULL        pathname <- Arguments$getWritablePathname(filename, path = path)    }}: missing value where TRUE/FALSE needed
```
