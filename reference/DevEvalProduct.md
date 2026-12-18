# The DevEvalProduct class

Package: R.devices\
**Class DevEvalProduct**\

`character`\
`~~|`\
`~~+--`[`BasicObject`](https://henrikbengtsson.github.io/R.oo/reference/BasicObject.html)\
`~~~~~~~|`\
`~~~~~~~+--``DevEvalProduct`\

**Directly known subclasses:**\
[DevEvalFileProduct](https://henrikbengtsson.github.io/R.devices/reference/DevEvalFileProduct.md)\

public class **DevEvalProduct**\
extends
[BasicObject](https://henrikbengtsson.github.io/R.oo/reference/BasicObject.html)\

A DevEvalProduct represents a handle to the "product" returned by
[`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)().

## Usage

``` r
DevEvalProduct(name=NULL, tags=NULL, type=NULL, ...)
```

## Arguments

- name, tags:

  The name and optional tags of the product.

- type:

  The device type.

- ...:

  Not used.

## Fields

The following (virtual; calculate on-the-fly) fields are available:

- `fullname`: the fullname of an image, e.g. 'foo,a,b'

- `name`: the part of the fullname before the first comma, e.g. 'foo'

- `tags`: the part of the fullname after the first comma, e.g. 'a,b'

## Author

Henrik Bengtsson
