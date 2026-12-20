# Changelog

## Version (development version)

- …

## Version 2.18.0

### New Features

- The default image name used by
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  and
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  when `name` is not specified, which is `"Rplot"`, can now be
  customized via
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md),
  e.g. `devOptions("*", name = "plot")`. The value can also be a
  function,
  e.g. `name = function() format(Sys.time(), "Rplots-%Y%m%d-%H%M%S")`.

- Add argument `rootPath` to
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md),
  and thus also
  [`toPNG()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  etc. If specified, image files are written to
  `file.path(rootPath, path)`, while the pathname of the returned
  product remains relative to `rootPath`,
  i.e. `file.path(path, filename)`. This makes it possible to use the
  output as-is in, for instance, Shiny apps where images must be stored
  under `www/`. The default can be set via
  `devOptions("*", rootPath = "www")`.

### Bug Fixes

- `devNew(type)` and `devEval(type)` did not pass all options set by
  `devOptions(type)` to the device function for devices without their
  own `nnn.options()` function,
  e.g. `devOptions("png", units = "cm", res = 300)` was ignored. Now
  options that are formal arguments of the device function are used as
  defaults, unless specified explicitly.

- `.devTypeName()` now looks for an exact device-type name before
  treating the type as a regular expression. This avoids infinite
  recursion in `devOptions("*")` at load time with R-devel, where an
  update of the regular-expression library made `"^*$"` match every
  string. Thanks to Kevin Ushey for the PR.

## Version 2.17.4

CRAN release: 2026-05-09

### Bug Fixes

- Fix `R CMD check` error in R-devel.

## Version 2.17.3

CRAN release: 2025-12-18

### Documentation

- Update URL in vignette to use HTTPS.

## Version 2.17.2

CRAN release: 2024-01-29

### Documentation

- Fix minor help-page mistake.

- LaTeX vignettes failed with
  `Undefined control sequence. \pdfsuppressptexinfo` with old LaTeX
  versions.

## Version 2.17.1

CRAN release: 2022-06-21

### Cleanup

- Package no longer imports `R.utils::inherits()`, which is deprecated
  and will eventually be removed.

- Vignette now uses `\pdfsuppressptexinfo=-1` to avoid PTEX metadata
  being recorded.

## Version 2.17.0

CRAN release: 2021-01-19

### Significant Changes

- All
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  functions now use the corresponding device type alias `"{nnn}"` rather
  than the specific device `nnn`,
  e.g. [`toPNG()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  will attempt to produce a PNG file using the set of device types that
  alias `"{png}"` specifies, whereas in the past
  [`toPNG()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  used only `"png"`.

### New Features

- Added support for specifying alternative device types,
  e.g. `"png|cairo_png"` will use the `"png"` type if available,
  otherwise the `"cairo_png"` type. If neither are available, an
  informative error message is produced.

- Added support for device alias types, e.g. `"{png}"` expands to
  `"png|cairo_png|CairoPNG|png2"`.

### Bug Fixes

- [`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
  did not always return the expected `arch`.

## Version 2.16.1

CRAN release: 2019-10-24

### CRAN Policies

- Package examples no longer outputs to figures/ folder in current
  working directory. Instead, it’s outputting to a temporary folder.

### Bug Fixes

- [`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
  for recordedplot would produce “Error in !is.na(arch) &&
  !is.na(arch\$arch) : ‘length(x) = 4 \> 1’ in coercion to ‘logical(1)’”
  with environment variable `_R_CHECK_LENGTH_1_LOGIC2_=true` set.

- [`getDevOption()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  could produce “Error in is.character(type) && type !=”\*” : ‘length(x)
  = 3 \> 1’ in coercion to ‘logical(1)’” with environment variable
  `_R_CHECK_LENGTH_1_LOGIC2_=true` set.

## Version 2.16.0

CRAN release: 2018-07-21

### New Features

- Add support for RStudio’s RStudioGD device,
  e.g. [`toRStudioGD()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  and
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  with `type = "RStudioGD"`.

- Added a `"null"` graphics device,
  [`nulldev()`](https://henrikbengtsson.github.io/R.devices/reference/nulldev.md),
  that voids all graphics output. It may also be opened by
  `devNew("nulldev")`. `devEval("nulldev", <expr>)`, and
  `toNullDev(<expr>)`, which will evaluate the expression while at the
  same time drop any plot output.

- Added
  [`suppressGraphics()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

### Bug Fixes

- Package did not install on R (\< 3.0.0) because **base64enc** (\>=
  0.1-3) failed to to install on those versions. Now require only
  **base64enc** (\>= 0.1-2).

## Version 2.15.1

CRAN release: 2016-11-10

### Bug Fixes

- Calling `devNew(type, ..., aspectRatio)` with `type` being a function
  and neither `width` nor `height` could be inferred from the devices
  type generated an error when trying to generate a warning.

- TESTS: Don’t test
  [`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
  on `recordedplot` objects that require coercion between endianess,
  which is yet not supported.

## Version 2.15.0

CRAN release: 2016-11-08

### New Features

- Printing a plot recorded by
  [`capturePlot()`](https://henrikbengtsson.github.io/R.devices/reference/capturePlot.md)
  now automatically falls back to replaying it coerced to the current
  machine’s architecture if the default replay fails.

- Added
  [`as.architecture()`](https://henrikbengtsson.github.io/R.devices/reference/architecture.md)
  for `recordedplot` objects to make it easy to coerce between 32-bit
  and 64-bit versions of a serialized recorded plot (e.g. via
  [`capturePlot()`](https://henrikbengtsson.github.io/R.devices/reference/capturePlot.md))
  so that it can be replotted everywhere.

## Version 2.14.0

CRAN release: 2016-03-09

### New Features

- Added
  [`capturePlot()`](https://henrikbengtsson.github.io/R.devices/reference/capturePlot.md)
  making it possible to capture low-level plot commands using
  [`grDevices::recordPlot()`](https://rdrr.io/r/grDevices/recordplot.html)
  such that the plot can be displayed / regenerated elsewhere, e.g. in a
  different / future R session. Requires R (\>= 3.3.0).

### Bug Fixes

- `devEval(pdf, ...)` without explicit argument `ext` would give an
  error.

### Software Quality

- Package test coverage is 91%.

## Version 2.13.2

CRAN release: 2015-12-16

### Significant Changes

- Package requires R (\>= 2.14.0), because of
  [`requireNamespace()`](https://rdrr.io/r/base/ns-load.html).

### Bug Fixes

- `devSetLabel(which, label)` gave an error if `which` was a label.

- Closing devices by their labels gave an error if they where not opened
  in ordered.

### Software Quality

- ROBUSTNESS: Increased package test coverage from 72% to 87%.

## Version 2.13.1

CRAN release: 2015-09-22

### New Features

- Add
  [`capabilitiesX11()`](https://henrikbengtsson.github.io/R.devices/reference/capabilitiesX11.md).

### Bug Fixes

- [`toX11()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  gave error “Device type ‘X11’ is not known/supported”.

- `devOptions(grDevices::png)` returned `devOptions("favicon")` - not
  `devOptions("png")` as expected.

### Code Refactoring

- Explicit import of **utils** and **graphics** functions.

## Version 2.13.0

CRAN release: 2015-02-22

### New Features

- When calling
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  on multiple devices then underlying graphics device functions no
  longer gives an error of unknown arguments, which means it is now
  possible to pass device specific arguments also when in multi-device
  calls, e.g. `devEval(c("x11", "png"), res = 100, { plot(1:10) })`.

### Bug Fixes

- `devNew("quartz", which = "foo")` could set the label of device
  [\#1](https://github.com/HenrikBengtsson/R.devices/issues/1)(!) when
  quartz devices was not supported. This was because
  [`quartz()`](https://rdrr.io/r/grDevices/quartz.html) only gives a
  warning (and not an error) when it is not supported, so the internal
  code thought the devices was successfully opened.

- Renaming incomplete files gave an error if there were already files
  renamed for similar reasons. Added package test.

- `devEval(type, ...)` gave ‘Error in strsplit (type, split = “\|”,
  fixed = TRUE’ if type was a device function. Added package tests
  showing that it’s possible to do
  `devEval(type = grDevices::png, ext = "png", plot(1:10))` in addition
  to `devEval(type = "png", ext = "png", plot(1:10))`.

### Software Quality

- TESTS: Package coverage 74% (was 64%).

### Code Refactoring

- Cleanup: Using
  [`requireNamespace()`](https://rdrr.io/r/base/ns-load.html) instead of
  [`require()`](https://rdrr.io/r/base/library.html) internally.

## Version 2.12.0

CRAN release: 2014-10-17

### New Features

- DEVICES: Added support for all `Cairo*` devices of the **Cairo**
  package.

- DEVICES: Added
  [`favicon()`](https://henrikbengtsson.github.io/R.devices/reference/favicon.md)
  device, which is a wrapper for
  [`png()`](https://rdrr.io/r/grDevices/png.html) with bells and
  whistles. It has its own device options. Updated
  [`toFavicon()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  to use default argument `field = "htmlscript"`, which generates an
  HTML script that dynamically sets the favicon.

- Several functions now supports specifying device type names by regular
  expressions, e.g. `devOptions("cairo_.*")` and
  `devEval("cairo_.*", name = "foo", { plot(1:10) })`. The latter will
  output one image file for each available `cairo_.*` device.

- Added support for “global” device options to fall back on if no set
  for the device type queried, e.g. `devOptions("*", pointsize = 14)`.

- Now arguments `sep`, `path`, `field` and `force` for
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  and the various
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  functions now utilizes
  [`getDevOption()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md),
  which is still backward compatibility with the old style R options.

- Now
  [`devIsInteractive()`](https://henrikbengtsson.github.io/R.devices/reference/devIsInteractive.md)
  without arguments returns all known interactive devices.

- ROBUSTNESS: Now package does a better job of checking whether a
  particular device is supported on the current system,
  cf. [`capabilities()`](https://rdrr.io/r/base/capabilities.html) and
  [`Cairo::Cairo.capabilities()`](https://rdrr.io/pkg/Cairo/man/Cairo.capabilities.html).

### Deprecated and Defunct

- Cleanup: Dropped argument `field` for
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  because the default is now NULL which corresponds to returning a
  `DevEvalProduct` object. In turn, this object has the pathname as it’s
  value, which was the previous default `field` value. Also,
  [`as.character()`](https://henrikbengtsson.github.io/R.devices/reference/as.character.DevEvalProduct.md)
  on this object returns the (relative) pathname.

- Cleanup: All old-style R options (e.g. `devEval/args/field`) have been
  deprecated. They will still work for a while but it is recommended to
  set them as `devOptions("*", field = ...)` instead.

## Version 2.11.5

### New Features

- Added `view()` and `!()` to `DevEvalProduct`.

### Bug Fixes

- [`devDone()`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)
  would close some devices despite them being on screen/interactive
  devices, e.g. an x11 device.

- `devNew(x11)` on Unix/Linux where the default `width` or `height`
  failed to be inferred would throw an error reporting on “cannot coerce
  type ‘closure’ to vector of type ‘character’”.

## Version 2.11.4

### New Features

- ROBUSTNESS: Now
  [`withPar()`](https://henrikbengtsson.github.io/R.devices/reference/withPar.md)
  also resets all the graphical parameters available upon entry even if
  no explicit ones were specified. This covers the case when `expr`
  changes the parameters, e.g. `withPar({ par(cex = 2L); plot(1:10) })`.

### Bug Fixes

- Now `getPathname(..., relative = FALSE)` returns the absolute
  pathname.

- [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  returned the incorrect options for device types `"eps"`, `"jpg2"`, and
  `"png2"`, if package was not attached.

## Version 2.11.3

### New Features

- Added
  [`getDevOption()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md).

### Bug Fixes

- On Windows,
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  assumed that the **grDevices** package was attached.

- `devOptions(type, name = NULL)` did not assign the option NULL.

- [`devDump()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  fell back on option `devDump/args/path`, but that would never happen.
  Dropping that option.

## Version 2.11.2

### Bug Fixes

\*`devEval("cairo_pdf", ...)` for generate an image file with a
\*.cairo_pdf filename extension. Now `devEval(..., ext = NULL)` does a
better job of inferring the default extension from the device type.

### Software Quality

- ROBUSTNESS: Added explicit package tests for
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md).

## Version 2.11.1

### New Features

- Added
  [`getData()`](https://henrikbengtsson.github.io/R.devices/reference/getDataURI.DevEvalFileProduct.md)
  to `DevEvalFileProduct`.

## Version 2.11.0

CRAN release: 2014-09-02

### New Features

- Added support for
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  to try multiple device types one-by-one until success,
  e.g. `devEval("png|jpg|bmp", ...)`.

## Version 2.10.0

### Significant Changes

- Changed default argument `field` for
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  from `"fullname"` to `"pathname"` as in
  `getOption("devEval/args/field", "pathname")`. This should work for
  most compilers including LaTeX, although for the latter it is
  preferred to use `"fullname"`. See the package vignette for details.

### Documentation

- Update package vignette with information on how to output image files
  of multiple formats in one call.

## Version 2.9.3

### Code Refactoring

- Cleanup: Removed false `R CMD check` NOTE.

- Bumped up the package dependencies.

## Version 2.9.2

CRAN release: 2014-05-18

### Code Refactoring

- Bumped up the package dependencies.

## Version 2.9.1

### New Features

- Added
  [`withPar()`](https://henrikbengtsson.github.io/R.devices/reference/withPar.md)
  for plotting with temporarily set graphical parameters.

## Version 2.9.0

### New Features

- Added
  [`toDefault()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  for plotting to the default device analogously to how the other
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  device functions works. Likewise, added
  [`toX11()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  [`toWindows()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  [`toQuartz()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  [`toCairoWin()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  [`toCairoX11()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md),
  and `toJavaGD()` for plotting to interactive/screen devices.

- Now it’s possible to use
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  to open a new or activate an existing interactive/screen device.

- Added support for (hidden) argument `which` to
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md),
  such that `devNew(type, which = which)` avoids opening a new device
  iff an existing device of the same device type and index/label already
  is opened. For instance, calling `devNew("X11", which = "foo")` will
  open an X11 device and label it `foo`. Subsequent calls will set the
  focus that same device.

### Bug Fixes

- Now `devEval("windows", { plot(1:10) })` no longer gives “Error:
  Detected new graphics devices that was opened but not closed while
  executing devEval(): ‘2’ (windows)”.

### Code Refactoring

- Bumped up package dependencies.

## Version 2.8.4

### New Features

- Added
  [`asDataURI()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  for converting an image file to an Base64-encoded data URI character
  string.

## Version 2.8.3

### New Features

- Added
  [`toFavicon()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  for outputting figures as HTML favicons.

## Version 2.8.2

CRAN release: 2014-01-03

### New Features

- Now the timestamp of the default path for
  [`devDump()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  is in the local one.

## Version 2.8.1

### Bug Fixes

- `devOptions(types)` would drop all options for combinations of device
  types that have identical sets of options,
  e.g. `types = c("png", "png")` or `types = c("bmp", "png")`.

### Code Refactoring

- Bumped up package dependencies.

- No longer need for an ad hoc NAMESPACE import.

## Version 2.8.0

### New Features

- Added
  [`devDump()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  which is short for calling
  `devEval(c("png", "pdf"), ..., which = devList(interactiveOnly = TRUE))`,
  i.e. it copies the content of open interactive (“screen”) devices.

- Added argument `interactiveOnly` to
  [`devList()`](https://henrikbengtsson.github.io/R.devices/reference/devList.md).

- If `expr` is missing,
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  copies the current active device and `devEval(which = devList())`
  copies all open devices. For example,
  `plot(1:10); devEval(c("png", "jpg", "pdf"), name = "myfig")`.

### Bug Fixes

- `devSet(which)` where `which` is a very large number could leave lots
  of stray temporary devices open when error “too many open devices”
  occurred. Now all temporary devices are guaranteed to be closed also
  when there is an error.

- [`devIsOpen()`](https://henrikbengtsson.github.io/R.devices/reference/devIsOpen.md),
  `dev(Get|Set)Label(which)` would not handle the case when the device
  was specified by an numeric `which` and there is a gap in the device
  list.

### Code Refactoring

- Now package imports (no longer suggests) the **base64enc** package.
  This way packages using **R.devices** do not have to specify also
  **base64enc** if they use dataURI-encoding of images.

## Version 2.7.3

### New Features

- ROBUSTNESS: Now
  [`devSet()`](https://henrikbengtsson.github.io/R.devices/reference/devSet.md)
  guarantees to close all temporary devices it opens.

## Version 2.7.2

CRAN release: 2013-10-16

### Software Quality

- ROBUSTNESS: Added package system tests for
  [`devSet()`](https://henrikbengtsson.github.io/R.devices/reference/devSet.md).

### Code Refactoring

- Now the package vignettes are in vignettes/ - and not in inst/doc/
  which will not be supported by R (\>= 3.1.0).

## Version 2.7.1

### Code Refactoring

- Cleanup: Now explicitly importing only what is needed in NAMESPACE.

- Bumped up package dependencies.

## Version 2.7.0

### New Features

- GENERALIZATION: Vectorized
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md),
  e.g. it is now possible to do
  `devEval(c("png", "pdf"), name = "MyPlot", { plot(1:10) })`. Added
  arguments `initially` and `finally` to
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).
  Contrary to `expr` which is evaluated for each graphics type/device,
  these are evaluated only once per call. This makes it possible to
  avoid repeating expensive computations.

- GENERALIZATION: Vectorized
  [`devIsInteractive()`](https://henrikbengtsson.github.io/R.devices/reference/devIsInteractive.md),
  [`devIsOpen()`](https://henrikbengtsson.github.io/R.devices/reference/devIsOpen.md),
  [`devGetLabel()`](https://henrikbengtsson.github.io/R.devices/reference/devGetLabel.md),
  [`devOff()`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md),
  and
  [`devDone()`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md).

- Now
  [`devOff()`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md)
  and
  [`devDone()`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)
  checks if device is opened before trying to close it. This avoids
  opening and closing of non-opened devices.

- Updated the formal defaults of several
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  arguments to be NULL. Instead, NULL for such arguments are translated
  to default internally. This was necessary in order to vectorize
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

- CONSISTENCY: Now
  [`devList()`](https://henrikbengtsson.github.io/R.devices/reference/devList.md)
  returns an empty integer vector (instead of NULL) if no open devices
  exists.

- ROBUSTNESS: The device functions that are not vectorize do now throw
  an informative error if passed a vector.

- Now the `R.devices` `Package` object is also available when the
  package is only loaded (but not attached).

### Software Quality

- ROBUSTNESS: Added several more package system tests.

### Code Refactoring

- ROBUSTNESS: Now declaring all S3 method in NAMESPACE.

- Cleanup: Removed fall back attachments of **R.utils** as these are no
  longer needed with **R.oo** (\>= 1.15.1).

## Version 2.6.1

CRAN release: 2013-09-18

### New Features

- ROBUSTNESS: Now
  [`getDataURI()`](https://henrikbengtsson.github.io/R.devices/reference/getDataURI.DevEvalFileProduct.md)
  throws an `Exception` is suggested package **base64enc** is not
  installed.

### Bug Fixes

- Some package examples and system tests assumed that the suggested
  package **base64enc** is installed.

- Package vignette assumed that **R.rsp** and **R.utils** are attached.

### Software Quality

- Bumped up package dependencies.

## Version 2.6.0

### New Features

- Added support for retrieving a Base64-encoded data URI string from a
  `DevEvalFile`.

- Added classes `DevEvalProduct` and `DevEvalFileProduct`, which are
  returned by
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

### Software Quality

- TESTS: Added package system tests.

## Version 2.5.2

### New Features

- Added
  [`devIsInteractive()`](https://henrikbengtsson.github.io/R.devices/reference/devIsInteractive.md).

### Bug Fixes

- Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  no longer passes a pathname to
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  for interactive devices, which in turn would generate warnings.

### Code Refactoring

- Package no longer utilizes `:::`.

## Version 2.5.1

### New Features

- Argument `ext` of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  can now be inferred from argument `type` also when `type` is passed
  via a string variable.

## Version 2.5.0

CRAN release: 2013-08-01

### New Features

- Added support the `win.metafile` (WMF) device type and added
  [`toWMF()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  creating (extended) WMF files. Since the file format is *extended*
  WMF, which often has file extension *.emf,
  [`toEMF()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  was also added.
  [`toEMF()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  uses the same device driver as
  [`toWMF()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  with the only difference that the file extension is* .emf instead of
  \*.wmf.

- Now
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  can query the options of multiple device types. Added arguments
  `options` and `drop` to
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md).

- Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  returns a list of class `DevEvalFile`.

### Documentation

- Hiding internal/legacy functions from the help index.

## Version 2.4.2

### New Features

- Added argument `sep` to
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  together with an option to set its default value.

## Version 2.4.1

### Code Refactoring

- Updated how vignettes are built and included.

## Version 2.4.0

### New Features

- Now
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  returns the index of the opened device.

- Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  and
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md),
  and hence
  [`toPNG()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  and so on, can be called without attaching the package,
  e.g. [`R.devices::toPNG()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md).

### Code Refactoring

- Cleanup: Now package only imports the **R.utils**. However, it will
  attach (“load”) **R.utils** as soon as
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  or
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  is called.

- Bumped up package dependencies.

## Version 2.3.0

### Code Refactoring

- Now the package vignette is built via the R (\>= 3.0.0) vignette
  engines, if available.

## Version 2.2.4

### Documentation

- Now all Rd `\usage{}` lines are at most 90 characters long.

## Version 2.2.3

### New Features

- ROBUSTNESS: Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  does a better job of making sure to close the same device as it
  opened. Previously it would close the current active device, which
  would not be the correct one if for instance other devices had been
  open in the meanwhile/in parallel.

## Version 2.2.2

CRAN release: 2013-04-02

### Code Refactoring

- Now package builds with both **R.rsp** (\< 0.9.1) and **R.rsp** (\>=
  0.9.1).

## Version 2.2.1

### Code Refactoring

- Bumped up package dependencies.

- Cleaned up the NAMESPACE file.

## Version 2.2.0

### Documentation

- Preparing package vignettes for the upcoming R 3.0.0 support for
  non-Sweave vignettes.

### Code Refactoring

- Bumped up package dependencies.

## Version 2.1.6

### New Features

- Changed default argument `field` for
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  from NULL to `getOption("devEval/args/field", NULL)`.

- Changed default argument `field` for
  [`toNNN()`](https://henrikbengtsson.github.io/R.devices/reference/toNNN.md)
  from `"fullname"` to `getOption("devEval/args/field", "fullname")`.

## Version 2.1.5

### Code Refactoring

- Specifying new DESCRIPTION field `VignetteBuilder`.

## Version 2.1.4

### Code Refactoring

- Utilizing new `startupMessage()` of **R.oo**.

## Version 2.1.3

CRAN release: 2012-11-20

### Documentation

- Minor corrections and clarifications in the vignette.

### Code Refactoring

- CONSISTENCY: Now using `throw()` instead of
  [`stop()`](https://rdrr.io/r/base/stop.html) everywhere.

- Only importing what is necessary from **R.methodsS3** and **R.oo**.

- Made all integer constants truly integers.

## Version 2.1.2

### Documentation

- Fixed minor typo in the vignette.

- In
  [`help(devEval)`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  the link to
  [`help(devNew)`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  was broken.

### Code Refactoring

- Updated versions of the package dependencies.

## Version 2.1.1

CRAN release: 2012-05-03

### New Features

- Now
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  returns options invisibly if some options were set, otherwise not,
  e.g. [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  versus `devOptions("png", width = 1024)`.

### Documentation

- Added a first draft of a package vignette.

## Version 2.1.0

### Code Refactoring

- Merged updates from the **R.utils** v1.13.1.

## Version 2.0.0

### Significant Changes

- Created package by extracting all methods in **R.utils** v1.9.1 that
  are related to graphical devices.

- The below change log shows the changes to the device methods while
  they were in **R.utils**. For this reason, we choose to set the
  version of this package such that it starts where we left **R.utils**.

## Version 1.9.1

### New Features

- Added
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md).

- Added default `width` and `height` values to
  [`eps()`](https://henrikbengtsson.github.io/R.devices/reference/eps.md).

- Turned
  [`png2()`](https://henrikbengtsson.github.io/R.devices/reference/png2.md)
  and
  [`jpeg2()`](https://henrikbengtsson.github.io/R.devices/reference/jpeg2.md)
  into plain functions without a generic. This is consistent with how
  [`eps()`](https://henrikbengtsson.github.io/R.devices/reference/eps.md)
  is defined.

- Now the default `width` is inferred from
  [`devOptions()`](https://henrikbengtsson.github.io/R.devices/reference/devOptions.md)
  if needed.

### Documentation

- Added an example to
  [`help(devEval)`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

## Version 1.8.6

### New Features

- Added argument `field` to
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

## Version 1.8.2

### New Features

- [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  no longer gives a warning about argument `aspectRatio` is specified
  when both or neither of `width` and `height` are given, and
  `aspectRatio == 1`.

## Version 1.7.5

### New Features

- Now `devEval("jpg", ...)` is recognized as `devEval("jpeg", ...)`.

## Version 1.7.3

### New Features

- Now argument `force` of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  defaults to `getOption("devEval/args/force", TRUE)`.

## Version 1.7.2

### New Features

- Now argument `path` of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  defaults to `getOption("devEval/args/path", "figures/")`.

- Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  does a better job of “cleaning up” `name` and `tags`.

## Version 1.7.1

### New Features

- [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  gained option `devNew/args/par`, which can be used to specify the
  default graphical parameters for
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md).
  Any additional parameters passed via argument `par` will override such
  default ones, if both specifies the same parameter.

- The automatic archiving of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  is not considered unless the **R.archive** package is loaded,
  regardless of option settings.

### Documentation

- The title of
  [`help(devDone)`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)
  was incorrect.

## Version 1.7.0

### New Features

- Now argument `aspectRatio` of
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  defaults to 1 (not NULL).

- REPRODUCIBLE RESEARCH: Now
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  archives any generated image files if **R.archive** option `devEval`
  is TRUE.

## Version 1.6.3

### New Features

- Added argument `par` to
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  for applying graphical parameters at the same time as the device is
  opened, which is especially useful when using
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md).

- Changed argument `force` of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  to default to TRUE.

## Version 1.6.2

### New Features

- Added trial version of
  [`devEval()`](https://henrikbengtsson.github.io/R.devices/reference/devEval.md)
  for simple creation of images.

- Added argument `aspectRatio` to
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md),
  which updates/sets the `height` or the `width`, if the one of the
  other is not given.

## Version 1.5.5

### New Features

- Now argument `which` to
  [`devSet()`](https://henrikbengtsson.github.io/R.devices/reference/devSet.md)
  can be any object. If not a single numeric or a single character
  string, then a checksum character string is generated using
  `digest::digest(which)`.

## Version 1.0.8

### New Features

- Now `devDone(which = 1)` does nothing. Before it gave an error.

### Bug Fixes

- Argument `type` of
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  did not take `function`:s.

## Version 1.0.6

### New Features

- Now
  [`devNew()`](https://henrikbengtsson.github.io/R.devices/reference/devNew.md)
  filters out arguments `file` and `filename` if the device is
  interactive.

## Version 1.0.4

### New Features

- Added several functions for extending the current functions dealing
  with devices. All added functions can address a device by a label in
  addition to the standard device index. The
  [`devGetLabel()`](https://henrikbengtsson.github.io/R.devices/reference/devGetLabel.md)
  and
  [`devSetLabel()`](https://henrikbengtsson.github.io/R.devices/reference/devSetLabel.md)
  gets and sets the label of a give device.
  [`devList()`](https://henrikbengtsson.github.io/R.devices/reference/devList.md)
  lists the indices of existing device named by their labels,
  cf. [`dev.list()`](https://rdrr.io/r/grDevices/dev.html). The
  functions
  [`devSet()`](https://henrikbengtsson.github.io/R.devices/reference/devSet.md)
  and
  [`devOff()`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md)
  work like [`dev.set()`](https://rdrr.io/r/grDevices/dev.html) and
  [`dev.off()`](https://rdrr.io/r/grDevices/dev.html) but accept labels
  as well. Furthermore, `devSet(idx)` will open a device with index
  `idx` if it does not exists, and `devSet(label)` a device with that
  label if not already opened. The
  [`devIsOpen()`](https://henrikbengtsson.github.io/R.devices/reference/devIsOpen.md)
  checks if a device is open or not. The
  [`devDone()`](https://henrikbengtsson.github.io/R.devices/reference/devDone.md)
  function calls
  [`devOff()`](https://henrikbengtsson.github.io/R.devices/reference/devOff.md)
  except for screen devices.

## Version 1.0.0

### Bug Fixes

- The default filename for
  [`eps()`](https://henrikbengtsson.github.io/R.devices/reference/eps.md)
  had extension \*.ps not \*.eps.

## Version 0.7.6

### New Features

- Since the
  [`png2()`](https://henrikbengtsson.github.io/R.devices/reference/png2.md)
  and
  [`jpeg2()`](https://henrikbengtsson.github.io/R.devices/reference/jpeg2.md)
  devices are in this package, the
  [`eps()`](https://henrikbengtsson.github.io/R.devices/reference/eps.md)
  device from **R.graphics** has been moved here for consistency.

## Version 0.6.0

### New Features

- Added trial versions of
  [`jpeg2()`](https://henrikbengtsson.github.io/R.devices/reference/jpeg2.md)
  and
  [`png2()`](https://henrikbengtsson.github.io/R.devices/reference/png2.md).
