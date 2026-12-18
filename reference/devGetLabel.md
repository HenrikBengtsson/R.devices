# Gets the labels of zero or more devices

Gets the labels of zero or more devices.

## Usage

``` r
devGetLabel(which=dev.cur(), ...)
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

Returns a [`character`](https://rdrr.io/r/base/character.html)
[`vector`](https://rdrr.io/r/base/vector.html). If a device does not
exist, an error is thrown.

## Author

Henrik Bengtsson

## See also

[`devSetLabel`](https://henrikbengtsson.github.io/R.devices/reference/devSetLabel.md)()
and
[`devList`](https://henrikbengtsson.github.io/R.devices/reference/devList.md)().
