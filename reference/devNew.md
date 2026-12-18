# Opens a new device

Opens a new device.

## Usage

``` r
devNew(type=getOption("device"), ..., scale=1, aspectRatio=1, par=NULL, label=NULL)
```

## Arguments

- type:

  A [`character`](https://rdrr.io/r/base/character.html) string
  specifying the type of device to be opened. This string should match
  the name of an existing device
  [`function`](https://rdrr.io/r/base/function.html).

- ...:

  Additional arguments passed to the device
  [`function`](https://rdrr.io/r/base/function.html), e.g. `width` and
  `height`. If not given, the are inferred from
  [`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)().

- scale:

  A [`numeric`](https://rdrr.io/r/base/numeric.html) scalar factor
  specifying how much the width and the height should be rescaled.

- aspectRatio:

  A [`numeric`](https://rdrr.io/r/base/numeric.html) ratio specifying
  the aspect ratio of the image. See below.

- par:

  An optional named [`list`](https://rdrr.io/r/base/list.html) of
  graphical settings applied, that is, passed to
  [`par`](https://rdrr.io/r/graphics/par.html), immediately after
  opening the device.

- label:

  An optional [`character`](https://rdrr.io/r/base/character.html)
  string specifying the label of the opened device.

## Value

Returns the device index of the opened device.

## Width and heights

The default width and height of the generated image is specific to the
type of device used. There is not straightforward programmatic way to
infer these defaults; here we use
[`devOptions`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)(),
which in most cases returns the correct defaults.

## Aspect ratio

The aspect ratio of an image is the height relative to the width. If
argument `height` is not given (or
[`NULL`](https://rdrr.io/r/base/NULL.html)), it is calculated as
`aspectRatio*width` as long as they are given. Likewise, if argument
`width` is not given (or [`NULL`](https://rdrr.io/r/base/NULL.html)), it
is calculated as `width/aspectRatio` as long as they are given. If
neither `width` nor `height` is given, then `width` defaults to
`devOptions(type)$width`. If both `width` and `height` are given, then
`aspectRatio` is ignored.

## Author

Henrik Bengtsson

## See also

[`devDone`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)()
and
[`devOff`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md)().
For simplified generation of image files, see
[`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)().
