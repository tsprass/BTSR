#' @param control a list with configurations to be passed to the optimization
#'   subroutines (fit only). Default is `control = NULL`. Missing arguments will
#'   receive default values. For details, see [fit.control].
#'
#' @param report logical; indicates whether the summary from the fitted model
#'   should be be printed (fit only). Default is `report = TRUE`, in which case
#'   `info` is automatically set to `TRUE`.
#'
#' @param complete logical; if FALSE returns only `yt`, else returns additional
#'   components (simulation only). Default is `complete = FALSE`.
#'
#' @param debug logical, if `TRUE` the output from FORTRAN is return (for
#'   debugging purposes). Default is `debug = FALSE`.
#'
#' @param ... further arguments passed to the internal functions. See, for
#'   instance, [summary.btsr] for details.
