# A JPEG device for Bitmap Files via GhostScript

A JPEG device for Bitmap Files via GhostScript.

## Usage

``` r
jpeg2(filename, width=480, height=480, res=144, type="jpeg", ...)
```

## Arguments

- filename:

  The name of the file to be produced.

- width, height:

  The width and height (in pixels) of the result image.

- res:

  The resolution of the image.

- type:

  The output type. See
  [`dev2bitmap`](https://rdrr.io/r/grDevices/dev2bitmap.html) for
  details.

- ...:

  Additional arguments passed to
  [`bitmap()`](https://rdrr.io/r/grDevices/dev2bitmap.html).

## Value

Returns nothing.

## Author

Henrik Bengtsson
