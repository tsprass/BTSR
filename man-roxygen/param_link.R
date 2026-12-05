#' @param error.scale either 0 or 1; the scale for the error term. Default is
#'   `error.scale = 1` (predictive scale).
#'
#' @param linkg link functions. Can be specified as a character, two-character
#'   vector or a named list. The corresponding text strings for currently
#'   available links are listed in [link.btsr]. Default values depend on the
#'   model. For some models default values override user specifications. See
#'   the Section [Link defaults][arguments.link] for details.
#'
#' @param linkh a character indicating which link must be associated to the
#'   chaotic process.  See the Section \sQuote{The BTSR structure} in
#'   [btsr-package] for details and [link.btsr] for valid links. Default is
#'   `linkh = "linear"`.
#'
#' @param configs.linkg a list with two elements, `ctt` and `power`, which
#'   define the constant \eqn{a} and the exponent \eqn{b} in the link function
#'   \eqn{g(x) = a x^b}. Each element can be specified as a numeric value, a
#'   vector of size 2 or a named list. The default is `configs.linkg = NULL`.
#'   See the Section [Link defaults][arguments.link]  for details.
#'
#' @param configs.linkh a list with extra configurations for the link \eqn{h}.
#'   For now, only used if `linkh = "linear"` or `"polynomial"`. Default is
#'   `configs.linkh = list(ctt = 1, power = 1)`.
#'
#' @details
#'
#' # Link defaults
#'
#' `linkh` and `configs.linkh` only apply to BARC models.\cr
#'
#' `linkg` can be specified in one of two ways
#' \itemize{
#'  \item \strong{Legacy structure:} a character or two-character vector. If
#'   only one string is provided, the same link name is used for `g11` and `g12`.
#'   Internally, this structure is automatically converted to the new format with
#'   `g2 = g21 = g22 = g23 = "linear"`.
#'
#'  \item \strong{New structure:} a named list with optional elements (order is
#'   irrelevant) `g11`, `g12`, `g2`, `g21`, `g22` and `g23`. These links apply,
#'   respectively, to \eqn{\mu_t}, \eqn{Y_t} (in the AR recursion or part 1),
#'   \eqn{\nu_t}, \eqn{\vartheta_t = g_2(\nu_t)}, \eqn{\vartheta_t} (in the AR
#'   recursion of part 2) and \eqn{e_{1t}} (to build the error term in part 2).
#' }
#' For models that do not have the \eqn{\nu} parameter, the links `g2`, `g21`,
#' `g22` and `g23` are set to `"linear"` for compatibility with Fortran
#' subroutines.
#'
#' Missing entries in the `linkg` list follow these rules
#' \itemize{
#'  \item If either `g11` or `g12` is missing (but not both), internally it is
#'  set `g12 = g11`.
#'
#'  \item If both `g11` and `g12` are missing, use the default values for the
#'  particular model (see below).
#'
#'  \item If `phi = NULL` for part 1, `g12` is not required, hence set to
#'  `"linear"` and ignored in Fortran.
#'
#'  \item If `phi = NULL` for part 2, `g22` is not required, hence set to
#'  `"linear"` and ignored in Fortran.
#'
#'  \item If either `g21` or `g22` is missing (but not both), internally it is
#'  set `g22 = g21`.
#'
#'  \item If both `g21` and `g22` are missing, use the default values for the
#'  particular model (see below).
#' }
#'
#' Default `linkg` values are model-dependent (based on the string provided with
#' `model`):
#' \itemize{
#'  \item For all models where \eqn{\nu} is constant over time:\cr
#'  internally, `g2`, `g21`, and `g22` are forced to `"linear"`, with \eqn{a = 1}.\cr
#'  \strong{Overrides any user specifications}.
#'
#'  \item iid samples:\cr
#'  \strong{Overrides any user specifications}.\cr
#'  `linkg = "linear"` (with \eqn{a = 1}). Internally converted to
#'   ```
#'   linkg = list(g11 = "linear", g12 = "linear", g2 = "linear"
#'                g21 = "linear", g22 = "linear", g23 = "linear")
#'   ```
#'
#'  \item BARFIMA, KARFIMA, ULARFIMA, UWARFIMA:\cr
#'  `linkg = "logit"`. Internally converted to
#'   ```
#'   linkg = list(g11 = "logit", g12 = "logit", g2 = "linear"
#'                g21 = "linear", g22 = "linear", g23 = "linear")
#'   ```
#'  \item GARFIMA:\cr
#'  `linkg = "log"`. Internally converted to
#'   ```
#'   linkg = list(g11 = "log", g12 = "log", g2 = "linear"
#'                g21 = "linear", g22 = "linear", g23 = "linear")
#'   ```
#'
#'  \item MARFIMA:\cr
#'  `linkg = "cloglog"`. Internally converted to
#'   ```
#'   linkg = list(g11 = "cloglog", g12 = "cloglog", g2 = "linear"
#'                g21 = "linear", g22 = "linear", g23 = "linear")
#'   ```
#'  \item BARFIMAV, GARFIMAV, KARFIMAV, UWARFIMAV:
#'
#'  `g11` and `g12` have the same default values as the particular model where
#'  \eqn{\nu} is constant over time.
#'
#'  \code{g2 = "default"}, meaning that `g2` is set as the the default link for
#'  the model.
#'    - For BARFIMAV `"default" = SIP` with \eqn{a = b = 1}.
#'    - For GARFIMAV \code{"default" = SIP} with \eqn{a = 0} and \eqn{b = 1}.
#'    - For remaining models `"default" = "linear"` with \eqn{a = 1}.
#'
#'  `g21` depends on the model.
#'    - For BARFIMAV `g21 = "logit"`
#'    - For any other model `g21 = "log"`.
#'
#'  For `g22`, the default is to assume  `g22 = g21`.
#'
#'  Finally, `g23 = "polynomial`, with \eqn{a = 1} and \eqn{b = 2} (set in
#'  `configs.link`)
#'
#'  \item Particular cases (e.g., BREG, BREGV) inherit defaults from parent
#'   models (except iid samples).
#'
#'  \item Tempered models have the same defaults as non-tempered ones.
#'
#'  \item BARC model (see [arguments.model]):\cr
#'  the default for `g11`/`g12` depends on whether the model reduces to its
#'  "pure" form, i.e. \eqn{\alpha = 0} (or missing, which is treated as
#'  zero), no regressors (`beta`) and no AR term (`phi`):
#'  \itemize{
#'   \item \strong{Pure} (\eqn{\alpha = 0}, no `beta`, no `phi`): `linkg =
#'   "linear"`. In this case \eqn{\eta_{1t}} reduces to the (bounded) chaotic
#'   term \eqn{h(T^{t-1}(U_0))}, so the identity link is safe and matches
#'   BARC's historical default.
#'
#'   \item \strong{Not pure} (\eqn{\alpha \neq 0}, and/or `beta` and/or `phi`
#'   present): `linkg = "logit"` (matching `BARFIMA`). A non-zero `alpha`
#'   alone is enough to leave the pure case, because the chaotic term always
#'   stays within a fixed range and a non-zero `alpha` simply shifts that
#'   whole range - possibly entirely outside the domain of \eqn{Y_t} - rather
#'   than only occasionally crossing the boundary.
#'  }
#'  This only changes the \strong{default}: a `linkg` value provided
#'  explicitly by the user is validated against the distribution's domain
#'  (rejected if incompatible) and otherwise used as given, in both the
#'  pure and the non-pure case.
#' }
#'
#' `configs.linkg` if provided, it must be provided as a list with optional
#' elements, `ctt` and `power`, which define the constant \eqn{a} and the
#' exponent \eqn{b} in the link function \eqn{g(x) = a x^b}. Each element in
#' this list can be specified in one of two ways
#' \itemize{
#'  \item \strong{Legacy structure:} a numeric value (applied uniformly across
#'  all linear links) or a numeric vector of length 2, which will be associated
#'  to `g11` and `g12`.
#'
#'  \item \strong{New structure:} a named list with optional elements (order is
#'  irrelevant) `g11`, `g12`, `g2`, `g21`, `g22` and `g23`.
#' }
#' For now, the arguments `ctt` and `power` are only used when the link function
#' is `"linear"` or `"polynomial"`. If `NULL`, default is to assume that `ctt`
#' and `power` are both equal to 1 for all links.
#'
#' @seealso [BTSR.model.defaults]: function to print default settings for a
#'   specified model
#'
