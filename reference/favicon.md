# Favicon graphics device

Device driver for PNG favicons (Favorite icon) also known as shortcut
icon, Web site icon, tab icon or bookmark icon. This driver is the same
as the png driver where some arguments have different default values.

## Usage

``` r
favicon(filename="favicon.png", width=32L, height=width, bg="transparent",
  par=list(mar = c(0, 0, 0, 0)), ...)
```

## Arguments

- filename:

  Default file name (pattern).

- width, height:

  The width and height of the figure.

- par:

  A named [`list`](https://rdrr.io/r/base/list.html) of graphical
  parameters to use.

- ...:

  Other arguments accepted by
  [`png()`](https://rdrr.io/r/grDevices/png.html).

## Value

A plot device is opened; nothing is returned.

## See also

Internally, [`png`](https://rdrr.io/r/grDevices/png.html) is used.

## Author

Henrik Bengtsson

## Examples

``` r
if (FALSE) { # \dontrun{
  favicon(width=32L)

  # is identical to

  suppressWarnings({
    png("favicon.png", width=32L, height=32L, bg="transparent",
                       par=list(mar=c(0,0,0,0)))
  })
} # }
```
