.onLoad <- function(libname, pkgname) {
  # CRAN's check machines forbid using more than two cores (Writing R
  # Extensions, "checking parallel"). The OpenMP-parallel correlation routines
  # otherwise default to every core on the host (24 on CRAN's Fedora runners),
  # which triggers "OMP: Warning #96: Cannot form a team with N threads" and can
  # make the vignette re-build hang. When R CMD check signals its core limit via
  # _R_CHECK_LIMIT_CORES_, cap the process-wide OpenMP thread count to two.
  # Outside checks the OpenMP default is left untouched, so ordinary users keep
  # full parallelism.
  chk <- Sys.getenv("_R_CHECK_LIMIT_CORES_", "")
  if (nzchar(chk) && !identical(tolower(chk), "false")) {
    set_omp_num_threads(2L)
  }
  invisible()
}
