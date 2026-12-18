# Automatically replays a recorded plot

This is identical to the
[`print()`](https://rdrr.io/r/grDevices/recordplot.html) method
available in grDevices, but if replaying the plot gives an error it will
also try to replay it after coercing the data structure to match the
architecture of the current machine. This will make it possible to, for
instance, replay a plot generated on a 32-bit machine on a 64-bit
machine.

## Usage

``` r
# S3 method for class 'RecordedPlot'
print(x, ...)
```

## Arguments

- x:

  A recorded plot of class `recordedplot`.

## Value

Returns `x` invisibly.

## See also

Internally,
[`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
is used to coerce to the current architecture.
