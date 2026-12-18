# Evaluate an R expression with graphical parameters set temporarily

Evaluate an R expression with graphical parameters set temporarily.

## Usage

``` r
withPar(expr, ..., args=list(), envir=parent.frame())
```

## Arguments

- expr:

  The R expression to be evaluated.

- ...:

  Named options to be used.

- args:

  (optional) Additional named options specified as a named
  [`list`](https://rdrr.io/r/base/list.html).

- envir:

  The [`environment`](https://rdrr.io/r/base/environment.html) in which
  the expression should be evaluated.

## Value

Returns the results of the expression evaluated.

## Details

Upon exit (also on errors), this function will reset *all* (modifiable)
graphical parameters to the state of options available upon entry. This
means any parameters *modified* from evaluating `expr` will also be
undone upon exit.

## Author

Henrik Bengtsson

## See also

Internally, [`eval`](https://rdrr.io/r/base/eval.html)() is used to
evaluate the expression, and
[`par`](https://rdrr.io/r/graphics/par.html) to set graphical
parameters.

## Examples

``` r
withPar({
  layout(1:4)

  withPar({
    plot(1:10)
    plot(10:1)
  }, pch=4)

  withPar({
    plot(1:10)
    plot(10:1)
  }, pch=0, bg="yellow")
}, mar=c(2,2,1,1))

```
