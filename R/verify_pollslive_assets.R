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
      "e7a4eea33fbe70e3bc01a87ba2c5d16e23610d36da358999a46828033b459899",
    "l11-pravdepodobnost-napadeni.png" =
      "fef021f7b26b49c4e85f60667e5be3d042d4b8551acdaca035c3d682280d62a2",
    "l11-nasobek-poissonova-modelu.png" =
      "f90a7c3a1323669c228b07c6d70d5971ffef67c6c146de2e952d14c42e235be1"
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
