#----------------------------------------------------------#
# Verify approved local evidence for the L12 retrieval quiz
#----------------------------------------------------------#

here::i_am("R/verify_pollslive_assets.R")

# These images are reviewed teaching inputs. Re-rendering them can change their
# bytes across R sessions and therefore makes immutable synchronization
# unreliable. R/render_pollslive_assets.R stays as their reproducible source;
# local PollsLive preparation verifies the approved bytes instead.
approved_assets <-
  c(
    "l11-pocet-keru-ochmetu.png" =
      "486ccad1d023981af3313a5cd1414e91da43f32706c40590769b2b14a72d7ae1",
    "l11-pravdepodobnost-napadeni.png" =
      "3012cbe000862a88450753741158563f65d53d38329c09572ab7bdd1208de17b",
    "l11-nasobek-poissonova-modelu.png" =
      "d6a0bf70d8b6a9d52e2fc3aa17b1cee0b0afbb10cffbddce8a8133deaf7f5da4"
  )

asset_paths <-
  here::here("pollslive", "assets", names(approved_assets))

missing_assets <-
  names(approved_assets)[!file.exists(asset_paths)]

if (
  length(missing_assets) > 0L
) {
  stop(
    "Missing approved PollsLive evidence assets: ",
    stringr::str_c(missing_assets, collapse = ", ")
  )
}

actual_checksums <-
  asset_paths |>
  purrr::map_chr(
    .f = ~ digest::digest(
      object = .x,
      algo = "sha256",
      file = TRUE
    )
  ) |>
  unname()

changed_assets <-
  names(approved_assets)[actual_checksums != unname(approved_assets)]

if (
  length(changed_assets) > 0L
) {
  stop(
    "Approved PollsLive evidence assets changed: ",
    stringr::str_c(changed_assets, collapse = ", ")
  )
}
