# Checks whether a device type is interactive or not

Checks whether a device type is interactive or not.

## Usage

``` r
devIsInteractive(types, ...)
```

## Arguments

- types:

  A [`character`](https://rdrr.io/r/base/character.html)
  [`vector`](https://rdrr.io/r/base/vector.html).

- ...:

  Not used.

## Value

Returns a [`logical`](https://rdrr.io/r/base/logical.html)
[`vector`](https://rdrr.io/r/base/vector.html) with
[`TRUE`](https://rdrr.io/r/base/logical.html) if the device type is
interactive, otherwise [`FALSE`](https://rdrr.io/r/base/logical.html).

## Author

Henrik Bengtsson

## See also

Internally,
[`deviceIsInteractive`](https://rdrr.io/r/grDevices/dev.interactive.html)
is used.
