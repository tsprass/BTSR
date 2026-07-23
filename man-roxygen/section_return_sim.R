#' @return
#' By default, the \emph{simulation function} return the simulated time series
#' `yt`. If `complete = TRUE`, it returns a list with the following components
#' \itemize{
#'  \item `model`: string with the name of the model.
#'
#'  \item `yt`: the simulated time series \eqn{Y_t}
#'
#'  \item `mut`: the conditional mean \eqn{\mu_t}
#'
#'  \item `etat`: the linear predictor(s)\cr For all models where \eqn{\nu} is
#'   constant over time, returns \eqn{\eta_{1t} = g_{11}(\mu_t)}\cr For models
#'   with time varying \eqn{\nu}, returns a matrix whose columns are
#'   \eqn{\eta_{1t} = g_{11}(\mu_t)} and \eqn{\eta_{2t} = g_{21}(\vartheta_t)}.
#'
#'  \item `nut`: the conditional precision \eqn{\nu_t} (only for models with time
#'   varying \eqn{\nu})
#'
#'  \item `varthetat`: the transformed time series \eqn{\vartheta_t = g_2(\nu_t)}.
#'   (only for models with time varying \eqn{\nu})\cr
#'   For BARFIMAV models, if `g2 = "default"`, then `varthetat` is the conditional
#'   dispersion given by \eqn{\vartheta_t = (1+\nu_t)^{-1}}.
#'
#'  \item `error`: the error term \eqn{e_{1t}}
#'
#'  \item `out.Fortran`: the output from Fortran (if requested).
#' }
