#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#        AI disclosure for optional illustrations
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Return the AI disclosure for an optional illustration
#'
#' Returns the visible AI disclosure only when the planned illustration
#' exists in `Presentation/Materials`, so an empty illustration slot
#' carries no stray caption. Relies on `path_materials` from the setup
#' chunk of the presentation.
#'
#' @param data_source Character scalar. File name of the illustration,
#'   relative to `path_materials`.
#'
#' @return A character scalar: the disclosure text, or `""`.
ai_disclosure <- function(data_source) {
  if (
    file.exists(here::here(path_materials, data_source))
  ) {
    return("Ilustrace vytvo\u0159en\u00e1 pomoc\u00ed AI.")
  }

  return("")
}
