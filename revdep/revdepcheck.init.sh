#! /usr/bin/env bash

if [[ -f revdep/data.sqlite ]]; then
    >&2 echo "ERROR: To wipe existing results, remove 'revdep/data.sqlite' first"
    exit 1
fi    

## Missing or outdated LaTeX packages
false && R --quiet --no-save <<EOF
    tinytex::install_tinytex(force = TRUE)
    message("TeX root: ", tinytex::tinytex_root())
    tinytex::tlmgr_update()

    tinytex::tlmgr_install(c("some-pkg"))
EOF


## ---------------------------------------------------------------------
## Phase 1
## ---------------------------------------------------------------------

## Add packages to check
revdep/run.R --add-children

## Drop packages failing on CRAN
pkgs_failing_on_cran=()
if [[ ${#pkgs_failing_on_cran[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_failing_on_cran[@]}"
fi

## Drop packages failing on Bioconductor
pkgs_failing_on_bioc=()
if [[ ${#pkgs_failing_on_bioc[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_failing_on_bioc[@]}"
fi

## Fails to install
pkgs_failing_install=()
if [[ ${#pkgs_failing_install[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_failing_install[@]}"
fi

## Drop packages that fail or time out
pkgs_failing_check=(BatChef)
if [[ ${#pkgs_failing_check[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_failing_check[@]}"
fi

## Too many cores due to detectCores /2026-09-23
pkgs_detectCores=()
if [[ ${#pkgs_detectCores[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_detectCores[@]}"
fi

# Too many cores /2026-09-23
pkgs_cores=()
if [[ ${#pkgs_cores[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_cores[@]}"
fi

## Too many threads /2026-04-16
pkgs_threads=()
if [[ ${#pkgs_threads[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_threads[@]}"
fi    

## Requires sequential processing due to clashes, e.g. port and cache 
pkgs_seq=()
if [[ ${#pkgs_seq[@]} -gt 0 ]]; then
    revdep/run.R --rm "${pkgs_seq[@]}"
fi

## Run revdep check
revdep/run.R


## ---------------------------------------------------------------------
## Phase 2
## ---------------------------------------------------------------------
## Set: Too many cores
if [[ ${#pkgs_cores[@]} -gt 0 ]]; then
    revdep/run.R --add "${pkgs_cores[@]}"
    OMP_NUM_THREADS=4 NSLOTS=4 revdep/run.R
fi    

## Set: Too many threads
if [[ ${#pkgs_threads[@]} -gt 0 ]]; then
    revdep/run.R --add "${pkgs_threads[@]}"
    OMP_NUM_THREADS=4 revdep/run.R
fi

## Sequential
if [[ ${#pkgs_seq[@]} -gt 0 ]]; then
    revdep/run.R --add "${pkgs_seq[@]}"
    R_REVDEPCHECK_NUM_WORKERS=1 NSLOTS=1 revdep/run.R
fi
