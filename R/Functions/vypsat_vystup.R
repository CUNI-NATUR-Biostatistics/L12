#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#        Print captured R output as a slide excerpt
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Print captured R output as a console excerpt
#'
#' Joins lines of captured R output (for example from
#' `utils::capture.output()`) and prints them, so that a chunk can show
#' a selected part of a longer output on a slide.
#'
#' @param radky Character vector. Lines of output to print.
#'
#' @return The joined text, invisibly. Called for its printed output.
vypsat_vystup <- function(radky) {
  res_text <-
    stringr::str_c(
      radky,
      collapse = "\n"
    )

  cat(res_text)

  return(invisible(res_text))
}
