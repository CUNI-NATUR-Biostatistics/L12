#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#            Include an optional illustration
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Include a planned illustration if it exists
#'
#' Shows a planned illustration from `Presentation/Materials` when its
#' file exists. Until it is generated, shows the fallback figure (if
#' given) or leaves the reserved slot empty. Planned files are listed in
#' `Presentation/Materials/GENERATED_IMAGES.md`. Relies on
#' `path_materials` and `include_local_figure()` from the setup chunk of
#' the presentation.
#'
#' @param data_source Character scalar. File name of the illustration,
#'   relative to `path_materials`.
#' @param fallback Character scalar or `NULL`. File name of a figure to
#'   show while the illustration does not exist. Default `NULL`.
#'
#' @return The included figure, or `NULL` invisibly.
include_optional_figure <- function(data_source, fallback = NULL) {
  path_figure <-
    here::here(path_materials, data_source)

  if (
    file.exists(path_figure)
  ) {
    return(include_local_figure(data_source))
  }

  if (
    !is.null(fallback)
  ) {
    return(include_local_figure(fallback))
  }

  return(invisible(NULL))
}
