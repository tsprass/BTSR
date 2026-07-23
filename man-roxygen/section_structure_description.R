#' @description
#' The package handles function arguments in two compatible formats
#' \itemize{
#'  \item \strong{Legacy structure} (pre-1.0.0). Used for models with fixed or
#'   no \eqn{\nu} parameter. Automatically converted to the new format when
#'   processed.
#'
#'  \item \strong{New structure} (1.0.0+). Required for models with
#'   time-varying \eqn{\nu} parameter.
#' }
#' All functions accept both formats seamlessly, ensuring backward compatibility.
#' The internal processing automatically standardizes to the new structure.
