#' @return
#' The \emph{fitting function} returns a list with the following components.
#'
#' \itemize{
#'  \item `model`: character; the same as the input argument.
#'
#'  \item `call`: string with a complete description of the model, including
#'   the AR and MA order.
#'
#'  \item `n`: the sample size used for estimation.
#'
#'  \item `series`: the observed time series \eqn{Y_t}
#'
#'  \item `gyt`: a vector or a matrix with the transformed time series
#'   \eqn{g_{11}(Y_t)} and \eqn{g_{12}(Y_t)}. Only returns a matrix if the links
#'   \eqn{g_{11}} and \eqn{g_{12}} are not the same.
#'
#'  \item `xreg`: a vector or matrix of regressors \eqn{\boldsymbol{X}_t} (if
#'   included in the model).
#'
#'  \item `control`: a list of control parameters.
#'
#'  \item `convergence`: An integer code. 0 indicates successful completion. The
#'   error codes depend on the algorithm used.
#'
#'  \item `message`: A character string giving any additional information
#'   returned by the optimizer (if any), or `NULL`.
#'
#'  \item `counts`: an integer giving the number of function evaluations.
#'
#'  \item `start`: the starting values used by the algorithm.
#'
#'  \item `coefficients`: The best set of parameters found.
#'
#'  \item `fitted.values`: in-sample forecast.\cr
#'   If \eqn{\nu_t} is fixed: a vector with the in-sample value of \eqn{\mu_t}.\cr
#'   If \eqn{\nu_t} is time varying: a matrix with the in-sample values of
#'   \eqn{\mu_t}, \eqn{\nu_t} and \eqn{\vartheta_t}.
#'
#'  \item `etat`: the linear predictor(s)\cr For models with \eqn{\nu} fixed,
#'   returns \eqn{\eta_{1t} = g_{11}(\mu_t)}\cr For models with time varying
#'   \eqn{\nu}, returns a matrix whose columns are \eqn{\eta_{1t} = g_{11}(\mu_t)}
#'   and \eqn{\eta_{2t} = g_{21}(\vartheta_t)}.
#'
#'  \item `error`: the error term \eqn{e_{1t}} (depends on the argument
#'   \code{error.scale})
#'
#'  \item `residual`: the observed values \eqn{Y_t} minus the fitted values
#'   \eqn{\mu_t}. The same as the `error` term if `error.scale = 0`.
#'
#'  \item `forecast`: the out-of-sample forecast. (if requested)\cr
#'  If \eqn{\nu_t} is fixed: a vector with the predicted values for \eqn{\mu_t}
#'  and \eqn{\eta_{1t}}\cr
#'  If \eqn{\nu_t} is time varying: a matrix the predicted values for \eqn{\mu_t}
#'  and \eqn{\eta_{1t}}, \eqn{\nu_t}, \eqn{\vartheta_t} and \eqn{\eta_{2t}}.
#'
#'  \item `xnew`: the observations of the regressors observed/predicted values
#'   corresponding to the period of out-of-sample forecast. Only included if
#'   `xreg` is not `NULL` and `nnew > 0`.
#'
#'  \item `sll`: the sum of the conditional log-likelihood (if requested)
#'
#'  \item `score`: the score vector (if requested)
#'
#'  \item `info.Matrix`: the information matrix (if requested)
#'
#'  \item `link`: the codes for the link functions (for summary purposes)
#'
#'  \item `configs`: a list with the configurations passed to FORTRAN to fit the
#'   model. This information is used by the prediction function.
#'
#'  \item `out.Fortran`: FORTRAN output  (if requested).
#' }
