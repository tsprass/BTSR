#' @param ignore.start optional; logical value indicating whether the argument
#'   `start` should be ignored (fit only). If starting values are not provided,
#'   the function uses the default values and `ignore.start` is ignored. In case
#'   starting values are provided and `ignore.start = TRUE`, those starting
#'   values are ignored and recalculated. The default is `ignore.start = FALSE`.
#'   Partial starting values are not allowed.
#'
#' @param start optional; a list with the starting values for the non-fixed
#'   coefficients of the model (fit only). The default is `start = NULL`, in
#'   which case the function [coefs.start] is used internally to obtain starting
#'   values for the parameters. For details on the expected format and the
#'   arguments that can be passed through  `coefs`, see the Section [Model
#'   coefficients][arguments.coefs].
#'
#' @param coefs a list with the coefficients of the model (simulation and
#'   extraction only). The default is `coefs = NULL`. For details on the
#'   expected format and the arguments that can be passed through `coefs`, see
#'   the Section [Model coefficients][arguments.coefs].
#'
#' @param lags optional; a list with the lags (integer values) that the entries
#'   in `coefs` or `start` correspond to (extract and fit only). The default is
#'   `lags = NULL`, in which the `lags` are computed from the `fixed.lags`
#'   argument (if provided). When components are missing or empty in both,
#'   `lags` and `fixed.lags`, the default behavior is to include all lags based
#'   on `nreg = ncol(xreg)`, `p`, and `q`. For details, see the Section [Model
#'   coefficients][arguments.coefs].
#'
#' @param fixed.values optional; a list with the values of the coefficients that
#'   are fixed (extract and fit only). The default is `fixed.values = NULL`. See
#'   the Section [Model coefficients][arguments.coefs].
#'
#' @param fixed.lags optional; a list with the lags (integer values) that the
#'   fixed values in `fixed.values` correspond to (extract and fit only). The
#'   default is `fixed.lags = NULL`. For missing components, fixed values will
#'   be set based on `lags`.
#'
#' @param lower optional; list with the lower bounds for the parameters (fit
#'   only). Default is `lower = NULL`. The default is to assume that the
#'   parameters have no lower bound except for `nu` and `lambda`, for which de
#'   default is 0. Only the bounds for bounded parameters need to be specified.
#'   The format of `lower` and the arguments that can be passed through this
#'   list are the same as the ones for `start`.
#'
#' @param upper optional; list with the upper bounds for the parameters (fit
#'   only). Default is `upper = NULL`. The default is to assume that the
#'   parameters have no upper bound. Only the bounds for bounded parameters need
#'   to be specified. The format of `lower` and the arguments that can be passed
#'   through this list are the same as the ones for `start`.
#'
#' @details
#'
#' # Model coefficients
#'
#' `start`, `coefs`, `fixed.values`, `lags` and `fixed.lags` can be specified in
#' one of two ways
#' \itemize{
#'  \item \strong{Legacy structure:} a list with optional components `alpha`,
#'  `beta`, `phi`, `theta`, `d`, `lambda`, `u0` (BARC only) and required
#'  argument `nu` (except for one-parameter models such as ULARMA and MARMA).
#'
#'  \item \strong{New structure:} a list with elements `part1` and `part2`, each
#'   being a list with with optional components `alpha`, `beta`, `phi`, `theta`,
#'   `d`, `lambda` and  `u0` (BARC only).
#' }
#'
#' The optional arguments in this lists are
#'  \itemize{
#'  \item `alpha`: a numeric value corresponding to the intercept. For i.i.d.
#'   corresponds to the mean of the distribution.
#'
#'  \item `beta`: a vector of coefficients corresponding to the regressors in
#'   `xreg`.
#'
#'  \item `phi`: a vector of autoregressive coefficients.
#'
#'  \item `theta`: for BARC models, this is the parameter for the map function
#'  (see [BARC.functions] for details). For any other model, this is a vector
#'  of moving average coefficients corresponding to the MA order.
#'
#'  \item`d`: a numeric value corresponding to the long memory parameter.
#'
#'  \item`lambda`: a numeric value corresponding to the tempering parameter.
#'
#'  \item `u0`: a numeric value in the interval \eqn{(0,1)}, corresponding to
#'   the value of the random variable \eqn{U_0}. See [BARC.functions] for
#'   details.
#'
#'  \item`nu`: distribution related parameter, usually the dispersion.
#' }
#'
#' The following rules apply for these lists and their arguments.\cr
#'
#' \emph{Simulation:}
#' \itemize{
#'  \item Passing `coefs` as an empty list will result in an error message.
#'
#'  \item `start` and `fixed.values` (consequently, `fixed.lags`) are not used.
#'
#'  \item If `xreg` is provided but `coefs` does not include a `beta` argument,
#'  an error message is issued.
#'
#'  \item `phi` must be a vector of length \eqn{p} (the AR order), meaning all
#'  coefficients must be provided, including zeros.
#'
#'  \item `theta` (non-BARC models) must be a vector of length \eqn{q} (the MA
#'  order), meaning all coefficients must be provided, including zeros.
#'
#'  \item `lambda` is ignored if the model does not include `d` or `d = 0`.
#' }
#'
#' \emph{Extraction:}
#' \itemize{
#'  \item One dimensional parameters (e.g. `alpha`) that do not appear in
#'   `coefs` are assume to be fixed.
#'
#'  \item `lambda` is ignored if the model does not include `d` or `d = 0`.
#'
#'  \item An error message will be issued if both `coefs` and `fixed.values` are
#'   both empty.
#'
#'  \item If \eqn{\nu} is not constant over time and `nu` is missing in both
#'   `coefs` and `fixed.values`, an error message is issued (except for
#'   one-parameter models such as ULARMA and MARMA). Ignored if the new format
#'   is used.
#' }
#'
#' \emph{Fitting:}
#' \itemize{
#'  \item One dimensional parameters (e.g. `alpha`) cannot appear in both
#'  `start` and `fixed.values`.
#'
#'  \item `coefs` is not used.
#'
#'  \item `tempered` is ignored if `d = FALSE`.
#' }
#'
#' \emph{Extraction and fitting:}
#' \itemize{
#'  \item Coefficients may include both fixed lags (with values in
#'  `fixed.values`) and non-fixed lags (with values in `coefs` or `start`).
#'
#'  \item `lags` and `fixed.lags` are complementary. Either suffices, or mix
#'   them (e.g., `lags` for some parameters, `fixed.lags` for others).
#'
#'  \item For one dimensional parameters, the lag is obviously always 1 and can
#'   be suppressed when the parameter added to the `fixed.values` list.
#'
#'  \item For extraction, if `coefs = NULL`, one dimensional parameters that do
#'  not appear in `fixed.values` are assumed to be non-fixed. The same goes for
#'  fitting when `start = NULL` or `ignore.start = TRUE`.
#'
#'  \item If `coefs`/`start` is provided, one dimensional parameters that do not
#'  appear in this list are assumed to be fixed.
#'
#'  \item By default, if a given vector has fixed lags and the corresponding
#'   entry in `fixed.values` is empty, the fixed values are set as zero.
#'
#'  \item If parameter values are provided in `coefs`, `start` or `fixed.values`
#'  and the size of the vector is not the same as the dimension of the
#'  parameters, either `lags` or `fixed.lags` must also be provided.
#' }
#'
