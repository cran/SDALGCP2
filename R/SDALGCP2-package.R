#' SDALGCP2: Discrete Log-Gaussian Cox Processes for Aggregated Disease Counts
#'
#' A faster, modernised successor to the \pkg{SDALGCP} package for fitting a
#' spatially discrete approximation to a log-Gaussian Cox process (SDA-LGCP) to
#' spatially aggregated disease counts. Performance-critical steps are
#' implemented in C++ via \pkg{RcppArmadillo}. See \code{DESIGN.md} in the
#' package source for the full design and statistical roadmap.
#'
#' @keywords internal
#' @importFrom ggplot2 .data
#' @importFrom stats setNames confint predict
"_PACKAGE"
