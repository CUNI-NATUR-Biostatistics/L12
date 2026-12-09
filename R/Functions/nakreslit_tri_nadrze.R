#----------------------------------------------------------#
#
#
#               CUNI-NATUR-Biostatistics L12
#
#     Three tanks: froglets, tank mean, treatment mean
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Plot three tanks with their froglets and reference lines
#'
#' Draws one panel per tank with the jittered froglet lengths, the
#' treatment mean (dashed), the tank mean (solid, treatment colour) and,
#' optionally, the tank level estimated by the mixed model. Used twice on
#' one slide (without and with the model) with the same seed, so the
#' jittered points stay in place.
#'
#' @param data_zabky Data frame with columns `panel` and `delka_tela_mm`,
#'   one row per froglet.
#' @param data_panely Data frame with columns `panel`, `vyschnuti`,
#'   `prumer_upravy_modelu`, `prumerna_delka_mm` and `uroven_modelu`,
#'   one row per tank.
#' @param s_modelem Logical scalar. Add the model estimate?
#' @param barvy_upravy Named character vector of treatment colours.
#' @param barva_bodu,barva_reference,barva_modelu Character scalars.
#'   Colours of the points, the treatment-mean line and the model line.
#' @param theme_grafu A ggplot2 theme added to the plot.
#'
#' @return A ggplot object.
nakreslit_tri_nadrze <- function(
    data_zabky,
    data_panely,
    s_modelem,
    barvy_upravy,
    barva_bodu,
    barva_reference,
    barva_modelu,
    theme_grafu) {
  res_plot <-
    ggplot2::ggplot() +
    ggplot2::facet_wrap(
      ggplot2::vars(.data$panel),
      nrow = 1
    ) +
    ggplot2::scale_color_manual(
      values = barvy_upravy,
      guide = "none"
    ) +
    ggplot2::scale_x_continuous(
      limits = c(-1, 1),
      breaks = NULL
    ) +
    ggplot2::labs(
      x = NULL,
      y = "D\u00e9lka t\u011bla (mm)"
    ) +
    theme_grafu +
    ggplot2::geom_point(
      data = data_zabky,
      mapping = ggplot2::aes(
        x = stats::runif(n = nrow(data_zabky), min = -0.35, max = 0.35),
        y = .data$delka_tela_mm
      ),
      alpha = 0.45,
      size = 1.8,
      color = barva_bodu
    ) +
    ggplot2::geom_hline(
      data = data_panely,
      mapping = ggplot2::aes(yintercept = .data$prumer_upravy_modelu),
      color = barva_reference,
      linetype = "dashed",
      linewidth = 1.3
    ) +
    ggplot2::geom_hline(
      data = data_panely,
      mapping = ggplot2::aes(
        yintercept = .data$prumerna_delka_mm,
        color = .data$vyschnuti
      ),
      linewidth = 3.2
    )

  if (
    s_modelem
  ) {
    res_plot <-
      res_plot +
      ggplot2::geom_hline(
        data = data_panely,
        mapping = ggplot2::aes(yintercept = .data$uroven_modelu),
        color = barva_modelu,
        linewidth = 1.1
      )
  }

  return(res_plot)
}
