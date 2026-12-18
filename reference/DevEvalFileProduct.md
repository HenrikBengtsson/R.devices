# The DevEvalFileProduct class

Package: R.devices\
**Class DevEvalFileProduct**\

`character`\
`~~|`\
`~~+--`[`BasicObject`](https://henrikbengtsson.github.io/R.oo/reference/BasicObject.html)\
`~~~~~~~|`\
`~~~~~~~+--`[`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md)\
`~~~~~~~~~~~~|`\
`~~~~~~~~~~~~+--``DevEvalFileProduct`\

**Directly known subclasses:**\
\

public class **DevEvalFileProduct**\
extends
[DevEvalProduct](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md)\

A DevEvalFileProduct is a
[`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md)
referring to a image file created by
[`devEval`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)().

## Usage

``` r
DevEvalFileProduct(filename=NULL, path=NULL, rootPath=NULL, ...)
```

## Arguments

- filename, path:

  The filename and the optional path of the image file product.

- rootPath:

  An optional root directory that `path` is relative to. If specified,
  the image file is located at `file.path(rootPath, path, filename)`,
  whereas the reported pathname is `file.path(path, filename)`.

- ...:

  Additional arguments passed to
  [`DevEvalProduct`](https://henrikbengtsson.github.io/R.devices/reference/DevEvalProduct.md).

## Fields

The following (virtual; calculate on-the-fly) fields are available:

- `pathname`: the (relative) pathname of the image file, e.g.
  'figures/foo,a,b.png'. This can be used to *link to* image files in
  for instance HTML and Markdown documents.

- `path`, the (relative) path to the image file, e.g. 'figures/'

- `filename`: the filename ("basename") of the image file, e.g.
  'foo,a,b.png'

- `fullname`: the fullname (the filename without the filename
  extension), e.g. 'foo,a,b'. It is recommended to use this when
  including images in LaTeX documents that use the
  `\usepackage{graphicx}` package.

- `name`: the part of the fullname before the first comma, e.g. 'foo'

- `tags`: the part of the fullname after the first comma, e.g. 'a,b'

- `dataURI`: the Base64-encoded Data URI representation of the image,
  e.g. 'data:image/png;base64,iVBORw0KGgoAAAA...'. This can be used to
  *include* ("inlining") image files in for instance self-contained HTML
  and Markdown documents.

- `data`: the character content of the image file. This can be used to
  *include* ("inlining") WebGL HTML-based image files in for instance
  self-contained HTML and Markdown documents.

## See also

In order to retrieve the Data URI, the base64enc package must be
installed.

## Author

Henrik Bengtsson
