# Closes zero or more devices

Closes zero or more devices.

## Usage

``` r
devOff(which=dev.cur(), ...)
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

Returns [`dev.cur()`](https://rdrr.io/r/grDevices/dev.html).

## Author

Henrik Bengtsson

## See also

[`devDone`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)().
Internally, [`dev.off()`](https://rdrr.io/r/grDevices/dev.html) is used.
