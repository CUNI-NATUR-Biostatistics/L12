#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#       Effective number of independent observations
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Compute the effective number of independent observations
#'
#' For a balanced design with `pocet_skupin` groups and
#' `pocet_v_skupine` observations per group, returns the number of
#' independent observations that carry the same information about a
#' group-level predictor, given the share of variance between groups
#' (intraclass correlation): n * m / (1 + (m - 1) * ICC).
#'
#' @param pocet_v_skupine Numeric vector. Observations per group.
#' @param pocet_skupin Numeric scalar. Number of groups.
#' @param podil_skupiny Numeric scalar between 0 and 1. Share of the
#'   variance that lies between groups.
#'
#' @return A numeric vector of the same length as `pocet_v_skupine`.
spocitat_efektivni_pocet <- function(
    pocet_v_skupine,
    pocet_skupin,
    podil_skupiny) {
  res_pocet <-
    pocet_skupin * pocet_v_skupine /
    (1 + (pocet_v_skupine - 1) * podil_skupiny)

  return(res_pocet)
}
