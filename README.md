

<div id="badges"><!-- pkgdown markup -->
<a href="https://CRAN.R-project.org/web/checks/check_results_R.devices.html"><img border="0" src="https://www.r-pkg.org/badges/version/R.devices" alt="CRAN check status"/></a> <a href="https://github.com/HenrikBengtsson/R.devices/actions?query=workflow%3AR-CMD-check"><img border="0" src="https://github.com/HenrikBengtsson/R.devices/actions/workflows/R-CMD-check.yaml/badge.svg?branch=develop" alt="R CMD check status"/></a>     <a href="https://app.codecov.io/gh/HenrikBengtsson/R.devices"><img border="0" src="https://codecov.io/gh/HenrikBengtsson/R.devices/branch/develop/graph/badge.svg" alt="Coverage Status"/></a> 
</div>

# R.devices: Unified Handling of Graphics Devices 

The R.devices package provides a unified way to create plots and image files, regardless of output format (EPS, PDF, PNG, SVG, TIFF, WMF, etc.). Switching format requires minimal changes in your code, and default device options, scales, and aspect ratios are controlled in the same way across all device types.  It is ideal for large-scale batch processing, because it never leaves open graphics devices or incomplete image files behind, even on errors or user interrupts.

## Example

Plot to a PNG file (`figures/foo.png`), and make sure the device is closed afterward, even if the plot code fails:

```r
library(R.devices)
toPNG("foo", path = "figures", aspectRatio = 0.7, {
  plot(1:10)
})
```

To get a PDF instead, use `toPDF()`, or specify the format by name:

```r
devEval(c("png", "pdf"), name = "foo", path = "figures", {
  plot(1:10)
})
```

Default device options can be set once, and apply to all devices of that type:

```r
devOptions("png", width = 480, height = 480)
```


## Installation
R package R.devices is available on [CRAN](https://cran.r-project.org/package=R.devices) and can be installed in R as:
```r
install.packages("R.devices")
```


### Pre-release version

To install the pre-release version that is available in Git branch `develop` on GitHub, use:
```r
remotes::install_github("HenrikBengtsson/R.devices", ref="develop")
```
This will install the package from source.  

<!-- pkgdown-drop-below -->

