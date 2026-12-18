# Lists the indices of the open devices named by their labels

Lists the indices of the open devices named by their labels.

## Usage

``` r
devList(interactiveOnly=FALSE, dropNull=TRUE, ...)
```

## Arguments

- interactiveOnly:

  If [`TRUE`](https://rdrr.io/r/base/logical.html), only open
  interactive/screen devices are returned.

- dropNull:

  If [`TRUE`](https://rdrr.io/r/base/logical.html), the "null" device
  (device index 1) is not returned.

- ...:

  Not used.

## Value

Returns a named [`integer`](https://rdrr.io/r/base/integer.html)
[`vector`](https://rdrr.io/r/base/vector.html).

## Author

Henrik Bengtsson

## See also

[`dev.list()`](https://rdrr.io/r/grDevices/dev.html).
