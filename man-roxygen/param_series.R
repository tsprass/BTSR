#' @param n the sample size of the output time series `yt` after burn-in
#'   (simulation only). Default is `n = 1`.
#'
#' @param nnew optional; the number of out-of sample predicted values required
#'   (extract and fit only). Default is `nnew = 0`.
#'
#' @param burn the length of the \sQuote{burn-in} period (simulation only).
#'   Default is `burn = 0`. The first `burn` values of the time series are
#'   discarded.
#'
#' @param yt numeric vector with the observed time series (extract and fit
#'   only). Missing values (NA's) are not allowed.
#'
#' @param y.start optional; an initial value for \eqn{Y_t} (to initialize
#'   recursions when \eqn{t < 1}). Default is `y.start = NULL`, in which case,
#'   the recursion assumes that \eqn{Y_t = g_{12}^{-1}(0)}, for \eqn{t < 1}.
#'   Only relevant if \eqn{p > 0}.
#'
#' @param rho the quantile being considered in the conditional distribution of
#'   \eqn{Y_t} (only present in Kumaraswamy and Unit-Weibull based models). It
#'   can be any positive number between 0 and 1. Default is `rho = 0.5`, which
#'   corresponds to the median.
#'
#' @param y.lower the lower limit for the Kumaraswamy density support. Default
#'   is `y.lower = 0`.
#'
#' @param y.upper the upper limit for the Kumaraswamy density support. Default
#'   is `y.upper = 1`.
#'
#' @param vt.start optional; an initial value for  \eqn{\vartheta_t} (to
#'   initialize recursions when \eqn{t < 1}). Default is `vt.start = NULL`, in
#'   which case, the recursion assumes that \eqn{\vartheta_t = g_{22}^{-1}(0)},
#'   for \eqn{t < 1}. Only relevant if \eqn{\nu} is time-varying and \eqn{p_2 >
#'   0}.
#'
#' @param e2.start optional; an initial value for  \eqn{g_{23}(e_{1t})} (to
#'   initialize recursions when \eqn{t < 1}). Default is `e2.start = NULL`, in
#'   which case, the recursion assumes that \eqn{e_{1t} = g_{23}^{-1}(0)}, for
#'   \eqn{t < 1}. Only relevant if \eqn{\nu} is time-varying and \eqn{q_2 > 0}
#'   or \eqn{d_2 > 0}.
