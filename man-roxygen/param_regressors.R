#' @param xreg optional; external regressors. Can be specified as a vector, a
#'   matrix or a list. Default is `xreg = NULL`. For details, see the Section
#'   [Regressors format][arguments.regressors].
#'
#' @param xnew optional; `nnew` new observations of the external regressors
#'   (extract and fit only). Follows the same format is the same as `xreg`.
#'   Default is `xnew = NULL`.
#'
#' @param xreg.start optional; initial value for the regressors (to initialize
#'   recursion). Can be specified as a vector or a list. Default is
#'   \code{xreg.start = NULL}, in which case, the average of the first \eqn{p}
#'   values (AR order) is used. Only relevant if `xreg` is provided, `xregar =
#'   TRUE` and \eqn{p > 0}. For details, see the Section
#'   [Regressors format][arguments.regressors].
#'
#' @param xregar a length 1 or 2 logical vector indicating whether `xreg` should
#'   be included in the AR recursion for each part of the model. Default is
#'   `xregar = TRUE`. Only relevant if \eqn{p > 0}. If a single value is
#'   provided and \eqn{\nu} is time-varying, the same option is assumed for both
#'   parts of the model. See the Section \sQuote{The BTSR structure} in
#'   [btsr-package] for details.
#'
#' @details
#'
#' # Regressors format
#'
#' In-sample (`xreg`) and out-of-sample values (`xnew`) for regressors can be
#' provided in two formats
#' \itemize{
#'  \item \strong{Legacy structure:} a vector or matrix. Internally `xreg` is
#'   converted to `xreg = list(part1 = xreg, part2 = NULL)`. The same applies to
#'   `xnew`
#'
#'  \item \strong{New structure:} a list with elements `part1` (regressors for
#'   first model component) and `part2` (regressors for second model component),
#'   each being a vector or matrix.
#' }
#'
#' `xreg.start` can be provided in two formats
#'  \itemize{
#'   \item \strong{Legacy structure:} a vector with initial values for each
#'    regressor. Internally `xreg.start` is converted to
#'    \code{xreg.start = list(part1 = xreg.start, part2 = NULL)}.
#'
#'   \item \strong{New structure:} a list with elements `part1` and `part2`,
#'    each a vector of initial values for the respective regressors.
#'  }
#'
#' The following rules apply to `xreg`, `xnew` and `xreg.start`
#' \itemize{
#'  \item if `model` corresponds to a case where \eqn{\nu} is constant over time
#'   (e.g., `model = "BARMA"`), `part2` is ignored.
#'
#'  \item For simulation, regressors must include `n + burn` observations.
#'
#' \item For model fitting, parameter initialization, or component extraction,
#'  the number of regressor observations must match the length of the observed
#'  time series `yt`.
#'
#'  \item When `xreg = NULL` or `nnew = 0`, `xnew` is ignored. If `nnew > 0` and
#'  the number of regressors in `xnew` does not match `xreg` an error message is
#'  issued.
#'
#' \item If starting values for `xreg` are not provided and \eqn{p_i > 0} for
#'  the \eqn{i}th part of the model, the default behavior is to assume
#'  \deqn{
#'   \displaystyle\boldsymbol{X}_t =
#'   \frac{1}{p_i}\sum_{k = 1}^{p_i} \boldsymbol{X}_k,
#'  \quad \text{for } t< 1.
#'  }
#' }
