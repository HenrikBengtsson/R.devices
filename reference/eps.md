# EPS graphics device

Device driver for Encapsulated Postscript. This driver is the same as
the postscript driver where some arguments have different default
values.

## Usage

``` r
eps(file="Rplot%03d.eps", width=7, height=7, horizontal=FALSE, paper="special",
  onefile=FALSE, ...)
```

## Arguments

- file:

  Default file name (pattern).

- width, height:

  The width and height of the figure.

- horizontal:

  If [`FALSE`](https://rdrr.io/r/base/logical.html), an horizontal EPS
  file is created, otherwise a portrait file is created.

- paper:

  A [`character`](https://rdrr.io/r/base/character.html) string
  specifying the paper type. Overrides the default of
  [`postscript()`](https://rdrr.io/r/grDevices/postscript.html).

- onefile:

  Not used.

- ...:

  Other arguments accepted by
  [`postscript()`](https://rdrr.io/r/grDevices/postscript.html).

## Value

A plot device is opened; nothing is returned.

## See also

This is just a convenient wrapper for
[`postscript`](https://rdrr.io/r/grDevices/postscript.html) with the
proper arguments set to generate an EPS file.

It is recommended to use
[`toEPS`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)()
instead.

## Author

Henrik Bengtsson

## Examples

``` r
if (FALSE) { # \dontrun{
  eps("foo.eps", width=7, height=7)

  # is identical to

  postscript("foo.eps", width=7, height=7, onefile=TRUE, horizontal=FALSE)

  # and

  dev.print(eps, "foo.eps", ...)

  # is identical to

  dev.print(postscript, "foo.eps", onefile=TRUE, horizontal=FALSE, paper="special", ...)
} # }
```
