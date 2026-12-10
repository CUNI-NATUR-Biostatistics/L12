#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#          Czech number with a typographic minus
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Format a number in Czech notation with a typographic minus sign
#'
#' Formats `x` with a decimal comma via `format_cz()` and replaces a
#' leading hyphen with the typographic minus sign (U+2212), so negative
#' values read correctly in slide text.
#'
#' @param x Numeric scalar to format.
#' @param digits Integer scalar. Number of decimal places. Default 2.
#'
#' @return A character scalar.
format_cz_minus <- function(x, digits = 2) {
  res_text <-
    stringr::str_replace(
      string = format_cz(x = x, digits = digits),
      pattern = "^-",
      replacement = "\u2212"
    )

  return(res_text)
}
