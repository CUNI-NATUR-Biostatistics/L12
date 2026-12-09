#----------------------------------------------------------#
#
#
#                         L12
#
#      Render PollsLive evidence assets (retrieves L11)
#
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

# The three evidence images reproduce displays from the L11 lecture on
# generalised linear models: the bar chart of mistletoe shrubs per stem, the
# table of predicted infection probabilities for three stem diameters and the
# exp() output of the Poisson model. They come from the L11 teaching data
# (Matula et al. 2015, Dryad, CC0); L12 keeps an unchanged copy in
# data/ochmet_duby.csv. The copy is verified by a line-ending-independent
# SHA-256 so that the check behaves the same on Windows and Linux checkouts.

here::i_am("R/render_pollslive_assets.R")

source_path <-
  here::here("data", "ochmet_duby.csv")

output_dir <-
  here::here("pollslive", "assets")

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

# Default seed of the course; no random numbers are drawn below
seed_kurz <- 900723L
set.seed(seed_kurz)

#----------------------------------------------------------#
# 1. Verify the source -----
#----------------------------------------------------------#

# Same content as L11 data/ochmet_duby.csv (raw file SHA-256
# a930455340957c4d91644df3cf0945a2536374518dc958a22e6e69af997dc7f1)
expected_source_hash <-
  "a930455340957c4d91644df3cf0945a2536374518dc958a22e6e69af997dc7f1"

text_source <-
  readLines(
    con = source_path,
    warn = FALSE,
    encoding = "UTF-8"
  ) |>
  stringr::str_c(collapse = "\n") |>
  stringr::str_c("\n")

hash_source <-
  digest::digest(
    object = text_source,
    algo = "sha256",
    serialize = FALSE
  )

if (
  !identical(hash_source, expected_source_hash)
) {
  stop(
    "data/ochmet_duby.csv does not match the pinned L11 source ",
    "(normalised SHA-256 ", hash_source, ")."
  )
}

#----------------------------------------------------------#
# 2. Rebuild the two L11 models -----
#----------------------------------------------------------#

data_ochmet <-
  readr::read_csv(
    file = source_path,
    show_col_types = FALSE
  )

mod_napaden <-
  stats::glm(
    formula = napaden ~ dbh_cm,
    family = stats::binomial,
    data = data_ochmet
  )

mod_pocet <-
  stats::glm(
    formula = pocet_ochmetu ~ dbh_cm,
    family = stats::poisson,
    data = data_ochmet
  )

data_cetnosti <-
  data_ochmet |>
  dplyr::count(pocet_ochmetu, name = "pocet_kmenu")

vec_dbh_predikce <-
  c(20, 30, 40)

predikce_napaden <-
  stats::predict(
    object = mod_napaden,
    newdata = data.frame(dbh_cm = vec_dbh_predikce),
    type = "response",
    se.fit = TRUE
  )

data_predikce <-
  tibble::tibble(
    dbh_cm = vec_dbh_predikce,
    pravdepodobnost = unname(predikce_napaden[["fit"]]),
    dolni = unname(
      predikce_napaden[["fit"]] - 1.96 * predikce_napaden[["se.fit"]]
    ),
    horni = unname(
      predikce_napaden[["fit"]] + 1.96 * predikce_napaden[["se.fit"]]
    )
  )

vec_nasobek <-
  exp(stats::coef(object = mod_pocet))

mat_nasobek_interval <-
  exp(stats::confint(object = mod_pocet))

# Numbers the quiz text, explanations and alt texts rely on
stopifnot(
  base::nrow(data_ochmet) == 1015L,
  identical(
    as.integer(dplyr::pull(data_cetnosti, pocet_ochmetu)),
    0:7
  ),
  identical(
    as.integer(dplyr::pull(data_cetnosti, pocet_kmenu)),
    c(919L, 58L, 17L, 12L, 5L, 1L, 1L, 2L)
  ),
  base::max(dplyr::pull(data_ochmet, dbh_cm)) == 48,
  isTRUE(all.equal(
    base::round(100 * dplyr::pull(data_predikce, pravdepodobnost), 1),
    c(3.0, 14.4, 47.3)
  )),
  isTRUE(all.equal(
    base::round(100 * dplyr::pull(data_predikce, dolni), 1),
    c(1.8, 11.6, 35.7)
  )),
  isTRUE(all.equal(
    base::round(100 * dplyr::pull(data_predikce, horni), 1),
    c(4.3, 17.1, 59.0)
  )),
  base::round(vec_nasobek[["dbh_cm"]], 3) == 1.163,
  base::round(mat_nasobek_interval["dbh_cm", ], 3) == c(1.139, 1.188)
)

#----------------------------------------------------------#
# 3. Shared styling -----
#----------------------------------------------------------#

cols <-
  c(
    parchment = "#F4F1EC",
    indigo = "#5D2890",
    graphite = "#2E2E2E",
    grey = "#8A8A8A",
    orange = "#F3A712"
  )

theme_quiz <-
  ggplot2::theme_minimal(base_size = 20) +
  ggplot2::theme(
    plot.background = ggplot2::element_rect(
      fill = cols[["parchment"]],
      colour = NA
    ),
    panel.grid.minor = ggplot2::element_blank(),
    plot.title = ggplot2::element_text(
      colour = cols[["indigo"]],
      face = "bold",
      size = 26
    ),
    plot.subtitle = ggplot2::element_text(colour = cols[["graphite"]]),
    text = ggplot2::element_text(colour = cols[["graphite"]])
  )

theme_table <-
  theme_quiz +
  ggplot2::theme(
    axis.text = ggplot2::element_blank(),
    axis.title = ggplot2::element_blank(),
    panel.grid = ggplot2::element_blank()
  )

save_quiz_plot <- function(plot, filename) {
  ggplot2::ggsave(
    filename = here::here(output_dir, filename),
    plot = plot,
    width = 10,
    height = 5.625,
    dpi = 160,
    bg = cols[["parchment"]]
  )
}

# Czech decimal comma and a space as the thousands separator
format_cz <- function(x, digits) {
  res_formatted <-
    formatC(
      x = x,
      format = "f",
      digits = digits,
      decimal.mark = ",",
      big.mark = " "
    )

  return(res_formatted)
}

#----------------------------------------------------------#
# 4. Q1: mistletoe shrubs per stem -----
#----------------------------------------------------------#

# Reproduces the L11 slide "Na vetsine kmenu neroste zadny ochmet": one bar per
# number of shrubs, the number of stems written above each bar
graf_q1 <-
  ggplot2::ggplot(
    data = data_cetnosti,
    mapping = ggplot2::aes(
      x = factor(pocet_ochmetu),
      y = pocet_kmenu
    )
  ) +
  ggplot2::geom_col(
    fill = cols[["grey"]],
    width = 0.7
  ) +
  ggplot2::geom_text(
    mapping = ggplot2::aes(label = format_cz(pocet_kmenu, 0)),
    vjust = -0.4,
    size = 6,
    colour = cols[["graphite"]]
  ) +
  ggplot2::scale_y_continuous(
    expand = ggplot2::expansion(mult = c(0, 0.1)),
    labels = function(x) format_cz(x, 0)
  ) +
  ggplot2::labs(
    title = "Kolik ke\u0159\u016f ochmetu roste na kmeni?",
    subtitle = "1 015 kmen\u016f dubu zimn\u00edho, Podyj\u00ed",
    x = "Po\u010det ke\u0159\u016f ochmetu na kmeni",
    y = "Po\u010det kmen\u016f"
  ) +
  theme_quiz +
  ggplot2::theme(
    panel.grid.major.x = ggplot2::element_blank()
  )

save_quiz_plot(
  plot = graf_q1,
  filename = "l11-pocet-keru-ochmetu.png"
)

#----------------------------------------------------------#
# 5. Q2: predicted probabilities of infection -----
#----------------------------------------------------------#

# Same values and format as the L11 table "Predikovana pravdepodobnost
# napadeni pro tri prumery kmene"
format_procenta <- function(x) {
  res_formatted <-
    stringr::str_c(format_cz(100 * x, 1), " %")

  return(res_formatted)
}

data_q2_bunky <-
  data_predikce |>
  dplyr::mutate(
    radek = dplyr::row_number(),
    prumer = stringr::str_c(dbh_cm, " cm"),
    pravdepodobnost = format_procenta(pravdepodobnost),
    interval = stringr::str_c(
      format_procenta(dolni),
      " a\u017e ",
      format_procenta(horni)
    )
  ) |>
  dplyr::select(radek, prumer, pravdepodobnost, interval) |>
  tidyr::pivot_longer(
    cols = c(prumer, pravdepodobnost, interval),
    names_to = "sloupec",
    values_to = "hodnota"
  ) |>
  dplyr::mutate(
    x = dplyr::case_when(
      sloupec == "prumer" ~ 0.14,
      sloupec == "pravdepodobnost" ~ 0.52,
      .default = 0.98
    )
  )

graf_q2 <-
  ggplot2::ggplot() +
  ggplot2::scale_x_continuous(limits = c(-0.02, 1.02)) +
  ggplot2::scale_y_continuous(limits = c(0.4, 4.6)) +
  ggplot2::labs(
    title = "Predikovan\u00e1 pravd\u011bpodobnost napaden\u00ed",
    subtitle = "Logistick\u00fd model: glm(napaden ~ dbh_cm, family = binomial)"
  ) +
  theme_table +
  ggplot2::annotate(
    geom = "text",
    x = c(0.14, 0.52, 0.98),
    y = 4.1,
    label = c(
      "Pr\u016fm\u011br kmene",
      "Pravd\u011bpodobnost napaden\u00ed",
      "95% interval spolehlivosti"
    ),
    hjust = 1,
    size = 6,
    colour = cols[["grey"]]
  ) +
  ggplot2::geom_text(
    data = data_q2_bunky,
    mapping = ggplot2::aes(
      x = x,
      y = 4 - radek,
      label = hodnota
    ),
    hjust = 1,
    size = 8.5,
    colour = cols[["indigo"]]
  )

save_quiz_plot(
  plot = graf_q2,
  filename = "l11-pravdepodobnost-napadeni.png"
)

#----------------------------------------------------------#
# 6. Q3: exp() output of the Poisson model -----
#----------------------------------------------------------#

# The console text is captured from the refitted model, so it shows exactly
# what R prints for the two calls of the L11 slide "O kolik procent vic
# ochmetu cekame na kmeni tlustsim o 1 cm?"
vec_vystup <-
  c(
    "> exp(x = coef(object = mod_pocet))",
    utils::capture.output(print(vec_nasobek)),
    "> exp(x = confint(object = mod_pocet))",
    utils::capture.output(print(mat_nasobek_interval))
  )

vec_vystup_y <-
  rev(seq_along(vec_vystup))

graf_q3 <-
  ggplot2::ggplot() +
  ggplot2::scale_x_continuous(limits = c(0, 1)) +
  ggplot2::scale_y_continuous(
    limits = c(0.3, length(vec_vystup) + 0.7)
  ) +
  ggplot2::labs(
    title = "N\u00e1sobek o\u010dek\u00e1van\u00e9ho po\u010dtu ochmet\u016f",
    subtitle = "Poisson\u016fv model: glm(pocet_ochmetu ~ dbh_cm, family = poisson)"
  ) +
  theme_table +
  ggplot2::annotate(
    geom = "text",
    x = 0.03,
    y = vec_vystup_y,
    label = vec_vystup,
    hjust = 0,
    family = "mono",
    size = 6.5,
    colour = dplyr::if_else(
      stringr::str_starts(vec_vystup, ">"),
      cols[["indigo"]],
      cols[["graphite"]]
    )
  )

save_quiz_plot(
  plot = graf_q3,
  filename = "l11-nasobek-poissonova-modelu.png"
)

message("Rendered three L12 PollsLive evidence assets (retrieving L11).")
