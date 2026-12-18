# Closes zero or more open devices except screen (interactive) devices

Closes zero or more open devices except screen (interactive) devices.

## Usage

``` r
devDone(which=dev.cur(), ...)
```

## Arguments

- which:

  An index ([`numeric`](https://rdrr.io/r/base/numeric.html))
  [`vector`](https://rdrr.io/r/base/vector.html) or a label
  ([`character`](https://rdrr.io/r/base/character.html))
  [`vector`](https://rdrr.io/r/base/vector.html).

- ...:

  Not used.

## Value

Returns (invisibly) [`dev.cur()`](https://rdrr.io/r/grDevices/dev.html).

## Author

Henrik Bengtsson

## See also

[`devOff`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md)().
[`dev.interactive`](https://rdrr.io/r/grDevices/dev.interactive.html).
