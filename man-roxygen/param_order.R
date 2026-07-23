#' @param inf a length 1 or 2 integer vector given the truncation point for
#'   infinite sums. Default is `inf = 1000`. See the Section [Model
#'   Order][arguments.order] for details.
#'
#' @param p optional; a length 1 or 2 integer vector given the order of the AR
#'   polynomial (extract and fit only). Default is `p = NULL`. See the Section
#'   [Model Order][arguments.order] for details.
#'
#' @param q optional; a length 1 or 2 integer vector given the order of the MA
#'   polynomial (extract and fit only). Default is `q = NULL`. See the Section
#'   [Model Order][arguments.order] for details.
#'
#' @param d a length 1 or 2 logical vector indicating whether the long memory
#'   parameter \eqn{d} should be included in the model either as a fixed or
#'   non-fixed parameter (fit only). If `d = FALSE`, internally the value of the
#'   parameter `d` is fixed as 0. In this case, if `start` or `fixed.values`
#'   include `d`, the value provided by the user is ignored.  If \eqn{\nu} is
#'   time-varying and a single value is provided it is assumed that \eqn{d_1 =
#'   d_2 = d}.
#'
#' @param tempered a length 1 or 2 logical vector indicating whether the
#'   tempering parameter \eqn{\lambda} should be included in the model either as
#'   a fixed or non-fixed parameter (fit only). If `tempered = FALSE`,
#'   internally the value of the parameter `lambda` is fixed as 0. In this case,
#'   if `start` or `fixed.values` include `lambda`, the value provided by the
#'   user is ignored.  If \eqn{\nu} is time-varying and a single value is provided
#'   it is assumed that \eqn{\lambda_1 = \lambda_2 = \lambda}.
#'
#' @details
#'
#' # Model Order
#'
#' The coefficients \eqn{\{c_{ik}\}_{k\geq 0}} are defined through the relation
#' (see the section \sQuote{The BTSR Structure} in [btsr-package])
#' \deqn{
#' c_i(z) := (1-e^{-\lambda_i}z)^{-d_i}\theta_i(z) = \sum_{k = 0}^\infty c_{ik}z^k, \quad i \in \{1,2\}.
#' }
#' where \eqn{\theta_i(z) = \sum_{k = 0}^{q_i} \theta_{ik}z^k} is the moving
#' average characteristic polynomial, with order \eqn{q_i}. For practical
#' purposes, the following approximation is used
#' \deqn{
#' c_i(z) \approx \sum_{k = 0}^{K_i} c_{ik}z^k,
#' }
#' for some \eqn{K_i} sufficiently large. \cr
#'
#' `inf` corresponds to the truncation point for all infinite sums using the
#' coefficients \eqn{\{c_{ik}\}_{k\geq 0}}, \eqn{i \in \{1,2\}}, including
#' samples generation and derivatives calculation. It can be provided as either
#' a single integer (legacy format) or a length 2 integer vector (new format)
#' specifying the trunction points for `part1`/`part2`. If \eqn{\nu} is
#' time-varying and a single value is provided the same value is used for both
#' parts. When \eqn{d = 0}, Fortran automatically sets `inf` to \eqn{q} (MA
#' order). \cr
#'
#' By default `p` and `q` are set to `NULL`, in which case their values are
#' computed internally, based on the size of the argument `phi` and `theta`,
#' respectively, in the lists of coefficients (or staring values), fixed lags,
#' and fixed values. For fitting purposes, if `p` (analogously, `q`) and `start`
#' are both `NULL`, an error message is issued. These parameters can be
#' provided as either a single integer (legacy format) or a length 2 integer
#' vector (new format) specifying orders for `part1`/`part2`. If \eqn{\nu} is
#' time-varying and a single value of `p` (analogously, `q`) is provided it is
#' assumed that \eqn{p_1 = p_2 = p} (analogously, \eqn{q_1 = q_2 = q}).

