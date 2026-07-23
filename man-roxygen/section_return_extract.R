#' @return
#' The \emph{extraction function} returns a list with the following components
#' \itemize{
#'  \item `model`: string with the name of the model.
#'
#'  \item `yt`: the simulated time series \eqn{Y_t}
#'
#'  \item `mut`: the conditional mean \eqn{\mu_t}
#'
#'  \item `etat`: the linear predictor(s)\cr For models with \eqn{\nu} fixed,
#'   returns \eqn{\eta_{1t} = g_{11}(\mu_t)}\cr For models with time varying
#'   \eqn{\nu}, returns a matrix whose columns are \eqn{\eta_{1t} = g_{11}(\mu_t)}
#'   and \eqn{\eta_{2t} = g_{21}(\vartheta_t)}.
#'
#'  \item `nut`: the conditional precision \eqn{\nu_t} (only for models with time
#'   varying \eqn{\nu})
#'
#'  \item `varthetat`: the transformed time series \eqn{\vartheta_t = g_2(\nu_t)}.
#'   (only for models with time varying \eqn{\nu})\cr
#'   For BARFIMAV models, if `g2 = "default"`, then `varthetat` is the conditional
#'   dispersion given by \eqn{\vartheta_t = (1+\nu_t)^{-1}}.
#'
#'  \item `error`: the error term \eqn{e_{1t}} (depends on the argument
#'   \code{error.scale})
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
#'  \item `score`: the score vector  (if requested)
#'
#'  \item `info.Matrix.`: the score vector  (if requested)
#'
#'  \item `D`, `T`, `E`, `h`: additional matrices and vectors used to calculate
#'   the score vector and the information matrix. (if requested)
#'
#'  \item `out.Fortran`: FORTRAN output  (if requested)
#' }
