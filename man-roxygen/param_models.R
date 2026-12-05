#' @param model character string (case-insensitive) indicating the model to be
#'   fitted to the data. Must be one of the options listed in the Section
#'   [Supported Models][arguments.model].
#'
#' @details
#'
#' # Supported Models
#'
#' Internally, all models are handled by the same function and all models can be
#' obtained from the more general case `"*ARFIMAV"`. When a particular model
#' (e.g. `"BREG"` or `"BARMA"`) is invoked some default values are assumed.
#'
#' Introduced in version 1.1.0, the `*ARTFIMAV` class generalizes the
#' `*ARFIMAV` class. For backward compatibility, the `*ARFIMAV` class
#' remains the reference class.
#'
#' The following table summarizes the available distributions and the
#' corresponding string to generate each model type. The character \code{V} at
#' the end of the string indicates that \eqn{\nu} is time-varying.
#' ```
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Distribution | i.i.d. | Regression | Short   | Long      | Tempered   | Chaotic |
#' |              | sample |            | Memory  | Memory    |            |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Beta         | BETA   | BREG       | BARMA   | BARFIMA   | BARTFIMA   | BARC    |
#' |              |        | BREGV      | BARMAV  | BARFIMAV  | BARTFIMAV  |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Gamma        | GAMMA  | GREG       | GARMA   | GARFIMA   | GARTFIMA   |         |
#' |              |        | GREGV      | GARMAV  | GARFIMAV  | GARTFIMAV  |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Kumaraswamy  | KUMA   | KREG       | KARMA   | KARFIMA   | KARTFIMA   |         |
#' |              |        | KREGV      | KARMAV  | KARFIMAV  | KARTFIMAV  |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Matsuoka     | MATSU  | MREG       | MARMA   | MARFIMA   | MARTFIMAV  |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Unit-Lindley | UL     | ULREG      | ULARMA  | ULARFIMA  | ULARTFIMAV |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' | Unit-Weibull | UW     | UWREG      | UWARMA  | UWARFIMA  | UWARTFIMA  |         |
#' |              |        | UWREGV     | UWARMAV | UWARFIMAV | UWARTFIMAV |         |
#' +--------------+--------+------------+---------+-----------+------------+---------+
#' ```
#'
#' The `BARC` model is available through the generic functions [btsr.sim],
#' [btsr.extract] and [btsr.fit] (e.g. `btsr.sim(model = "BARC", ...)`).
#' `BARC.sim`, `BARC.extract` and `BARC.fit` remain available for backward
#' compatibility (see [BARC.functions]).
#'
#' # Default values
#'
#' All models are special cases of the general `"*ARFIMAV"` structure. When a
#' specific model is selected via `model = "NAME"`, the package automatically
#' applies these default configurations (any parameter that does not appear in
#' the equations below is ignored)
#'
#' \strong{i.i.d samples} (e.g., BETA, GAMMA,...)
#' \deqn{
#'  \eta_{1t} = \alpha_1 = \mu, \quad \eta_{2t} = \alpha_2  = \nu.
#' }
#' Fixed
#' ```
#' p <- q <- d <- 0
#' xreg <- NULL
#' linkg <- list(g11 = "linear", g2 = "linear",
#'               g21 = "linear", g23 = "linear")
#' ```
#'
#'
#' \strong{Regression models with \eqn{\nu_t} constant over time} (e.g., BREG,
#' GREG,...)
#' \deqn{
#'  \eta_{1t} =
#'  g_{11}(\mu_t) = \alpha_1 + \boldsymbol{X}_{1t}'\boldsymbol{\beta}_1,
#'  \quad
#'  \eta_{2t} = \alpha_2 = \nu.
#'  }
#' Fixed
#' ```
#' p <- q <- d <- 0
#' xreg <- list(part1 = "user's regressors", part2 = NULL)
#' linkg <- list(g11 = "user's choice", g12 = "linear",
#'               g2 = "linear", g21 = "linear", g23 = "linear")
#' ```
#'
#' \strong{Regression models with \eqn{\nu_t} varying on time} (e.g. BREGV,
#' GREGV)
#'  \deqn{
#'   \eta_{1t}  =
#'   g_{11}(\mu_t) = \alpha_1 + \boldsymbol{X}_{1t}'\boldsymbol{\beta}_1,
#'   \quad
#'   \eta_{2t}  =
#'   g_{21}(g_2(\nu_t)) = \alpha_2 + \boldsymbol{X}_{2t}'\boldsymbol{\beta}_2.
#'  }
#' Fixed
#' ```
#' p <- q <- d <- 0
#' linkg <- list(g11 = "user's choice", g12 = "linear",
#'               g2 = "user's choice", g21 = "user's choice",
#'               g22 = "linear", g23 = "linear")
#' ```
#'
#' \strong{Short-memory models with \eqn{\nu} constant over time (ARMA-like)} (e.g. BARMA,
#' GARMA,...)
#'  \deqn{
#'   \begin{aligned}
#'   \eta_{1t} & =
#'   g_{11}(\mu_t) = \alpha_1 + \boldsymbol{X}_{1t}'\boldsymbol{\beta}_1 +
#'   \sum_{i=1}^{p_1} \phi_{1i}\bigl(g_{12}(Y_{t-i})-
#'   I_{X_1}\boldsymbol{X}_{1(t-i)}'\boldsymbol{\beta}_1\bigr) +
#'   \sum_{k=1}^{q_1} \theta_{1k} e_{1,t-k}, \\
#'   \eta_{2t} &  = \alpha_2 = \nu.
#'   \end{aligned}
#'   }
#' Fixed
#' ```
#' d <- 0
#' xreg <- list(part1 = "user's regressors", part2 = NULL)
#' linkg <- list(g11 = "user's choice", g12 = "user's choice",
#'               g2 = "linear", g21 = "linear", g23 = "linear")
#' ```
#'
#' \strong{Short-memory models with \eqn{\nu_t} varying on time} (e.g. BARMAV,
#' GARMAV,...)
#'  \deqn{
#'   \begin{aligned}
#'   \eta_{1t} & =
#'   g_{11}(\mu_t) =\alpha_1 + \boldsymbol{X}_{1t}'\boldsymbol{\beta}_1 +
#'   \sum_{i=1}^{p_1} \phi_{1i}\big(g_{12}(Y_{t-i})-
#'   I_{X_1}\boldsymbol{X}_{1(t-i)}'\boldsymbol{\beta}_1\big) +
#'   \sum_{k=1}^{q_1} \theta_{1k} r_{t-k},\\
#'   \vartheta_t & = g2(\nu_t)\\
#'   \eta_{2t} &
#'   = g_{21}(\vartheta_t) =\alpha_2 + \boldsymbol{X}_{2t}' \boldsymbol{\beta}_2
#'   + \sum_{i=1}^{p_2} \phi_{2i}\big(g_{22}(\vartheta_{t-i})-
#'   I_{X_2}\boldsymbol{X}_{2(t-i)}'\boldsymbol{\beta}_2\big) +
#'   \sum_{k=1}^{q_2} \theta_{2k}  g_{23}(e_{1,t-k}).
#'   \end{aligned}
#'  }
#' Fixed
#' ```
#' d <- 0
#' ```
#'
#' \strong{Long-memory models with \eqn{\nu} constant over time (ARFIMA-like
#' models)} (e.g. BARFIMA, GARFIMA,...)
#' \deqn{
#'  \begin{aligned}
#'  \eta_{1t} & =
#'  g_{11}(\mu_t) =\alpha_1 + \boldsymbol{X}_{1t}'\boldsymbol{\beta}_1 +
#'  \sum_{i=1}^{p_1} \phi_{1i}\big(g_{12}(Y_{t-i})-
#'  I_{X_1}\boldsymbol{X}_{1(t-i)}'\boldsymbol{\beta}_1\big) +
#'  \sum_{k=1}^\infty c_{1k} r_{t-k},\\
#'  \eta_{2t} &  =\alpha_2 =  \nu.
#'  \end{aligned}
#' }
#' Fixed
#' ```
#' p <- c("user's p", 0)
#' q <- c("user's q", 0)
#' d <- c("user's d", 0)
#' xreg <- list(part1 = "user's regressors", part2 = NULL)
#' linkg <- list(g11 = "user's choice", g12 = "user's choice",
#'               g2 = "linear", g21 = "linear", g23 = "linear")
#' ```
#'
#' \strong{tempered long-memory models with \eqn{\nu} constant over time (ARTFIMA-like
#' models)} (e.g. BARTFIMA, GARTFIMA,...): same as long-memory models, but adds the
#' \eqn{\lambda} parameter to build the \eqn{c_k}'s coefficients.
#'
#' # Reproducing Models from the Literature
#'
#' This section summarizes how to replicate well-known time series models from
#' the literature using the BTSR package. For each model type, we provide the
#' necessary parameter settings and references to the original publications.
#' These configurations act as templates, helping users correctly apply the
#' package to reproduce results or extend established models.
#'
#' Key arguments (e.g., \code{error.scale}, \code{xregar}, \code{y.lower},
#' \code{y.upper}, \code{rho}) should be set to match the specifications in the
#' referenced articles. While we focus on the `btsr.*` functions (see
#' [BTSR.functions]), all models can also be implemented using the corresponding
#' parent model functions (for details, see [BTSR.parent.models]).
#'
#' \strong{i.i.d. samples}: The arguments `error.scale` and `xregar` are
#' ignored.
#' \itemize{
#'  \item Beta distribution with parameters  `shape1` and `shape2` compatible
#'   with the one from [rbeta]:
#'   ```
#'   model = "BETA"
#'   alpha = shape1/(shape1 + shape2)
#'   nu = shape1 + shape2
#'   ```
#'
#'  \item Gamma distribution with parameters `shape` and `scale` compatible with
#'   the one from [rgamma]:
#'   ```
#'   model = "GAMMA"
#'   alpha = shape*scale
#'   nu = shape
#'   ```
#'
#'  \item Kumaraswamy distribution with shape parameters `shape1` and `shape2`
#'   (respectively denoted by \eqn{a} and \eqn{b} in
#'   \insertCite{kumaraswamy1980;nobrackets}{BTSR}):
#'   ```
#'   model = "KUMA"
#'   alpha = (y.lower - y.upper)*(1 - (1-rho)^1/shape2)*1/shape1 + y.lower
#'   nu = shape1
#'   ```
#'   \strong{Warning:} Choose \eqn{\mu},  \eqn{\nu} and \eqn{\rho} carefully
#'   since \eqn{|\log(1-\rho)| >> |\log(1 - \mu^\nu)|} may cause numerical
#'   instability.
#'
#'  \item Matsuoka distribution with shape parameter `shape`
#'   \insertCite{matsuoka2024}{BTSR}:
#'   ```
#'   model = "MATSU"
#'   alpha = (shape/(shape+1))^(3/2)
#'   ```
#'
#'  \item Unit-Lindley distribution with parameter `theta`
#'   \insertCite{mazucheli2018}{BTSR}:
#'   ```
#'   model = "UL"
#'   alpha = 1/(1 + theta)
#'   ```
#'
#'  \item Unit-Weibull distribution with parameter `mu`, `beta` and `tau` from
#'   \insertCite{mazucheli2019}{BTSR}:
#'   ```
#'   model = "UW"
#'   alpha = mu
#'   nu = beta
#'   rho = tau
#'   ```
#' }
#'
#' \strong{Regression models}: the argument `error.scale` and all entries but
#'  `g11` in `linkg` are ignored
#' \itemize{
#'  \item Beta regression \insertCite{ferrari2004}{BTSR}: `model = "BREG"`
#'
#'  \item Kumaraswamy regression \insertCite{mitnikbaek2013}{BTSR}:
#'   \code{model = "KREG"}.
#'
#'  \item Unit-Lindley regression \insertCite{mazucheli2018}{BTSR}:
#'   \code{model = "ULREG"}.
#'
#'  \item Unit-Weibull regression \insertCite{mazucheli2019}{BTSR}:
#'   \code{model = "UWREG"}.
#' }
#'
#' \strong{ARMA-like models}
#'  \itemize{
#'  \item BARMA model \insertCite{rocha2009,rocha2017}{BTSR}:
#'  ```
#'  model = "BARMA"
#'  error.scale = 1
#'  xregar = TRUE
#'  ```
#'
#'  \item KARMA model \insertCite{bayer2017}{BTSR}:
#'  ```
#'  model = "KARMA"
#'  error.scale = 1
#'  xregar = TRUE
#'  y.lower = 0
#'  y.upper = 1
#'  rho = 0.5
#'  ```
#'
#'  \item GARMA model \insertCite{prass2025}{BTSR}:
#'  ```
#'  model = "GARMA"
#'  error.scale = 0
#'  ```
#'
#'  \item MARMA model \insertCite{pumi2026matsu}{BTSR}:
#'  ```
#'  model = "MARMA"
#'  error.scale = 1
#'  xregar = TRUE
#'  ```
#'
#'  \item ULARMA model \insertCite{pumi2025ul}{BTSR}:
#'  ```
#'  model = "ULARMA"
#'  error.scale = 1
#'  xregar = TRUE
#'  ```
#' }
#'
#' \strong{ARFIMA-like models}
#' \itemize{
#'  \item BARFIMA model \insertCite{pumi2019}{BTSR}:
#'  ```
#'  model = "BARFIMA"
#'  error.scale = 1
#'  xregar = TRUE
#'  d = TRUE (for fitting)
#'  ```
#' }
#'
#' \strong{Chaotic models}
#' \itemize{
#'  \item BARC model \insertCite{pumi2021}{BTSR}: set `model = "BARC"` and
#'  `error.scale = 1`. Available through [btsr.sim], [btsr.extract] and
#'  [btsr.fit] (e.g. `btsr.sim(model = "BARC", ...)`); see also
#'  [BARC.functions] for the model arguments (`map`, `theta`, `u0`,
#'  `linkh`, ...) and the Section [Link defaults][arguments.link] for the
#'  default `linkg` used by BARC.
#'  }
#'
#' @references \insertAllCited{}
