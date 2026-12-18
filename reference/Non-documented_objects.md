# Non-documented objects

This page contains aliases for all "non-documented" objects that
`R CMD check` detects in this package.

Almost all of them are *generic* functions that have specific document
for the corresponding method coupled to a specific class. Other
functions are re-defined by `setMethodS3()` to *default* methods.
Neither of these two classes are non-documented in reality. The rest are
deprecated methods.

## Author

Henrik Bengtsson
