# Run once after cloning: source("setup.R")

# Packages in renv.lock only build on the R minor version they were locked
# with: newer R releases remove parts of the C API that older package
# versions use, so restore() fails partway through.
lockfile <- renv::lockfile_read("renv.lock")
lock_r_version <- numeric_version(lockfile$R$Version)
session_r_version <- getRversion()
if (session_r_version[1, 1:2] != lock_r_version[1, 1:2]) {
  stop(
    "renv.lock was made with R ", lock_r_version,
    " but this session runs R ", session_r_version, ".\n",
    "Switch to R ", lock_r_version[1, 1:2], ".x (on Posit Cloud: the R version ",
    "menu at the top right of the IDE) and run source(\"setup.R\") again."
  )
}

renv::restore(prompt = FALSE)

library(INLA)

# The inla binary bundled in the INLA package often fails on Linux, so on
# Linux we replace it with the build for this distribution.
if (Sys.info()[["sysname"]] == "Linux") {
  os_release <- readLines("/etc/os-release")
  os_name <- sub('^NAME="?([^"]*)"?$', "\\1", grep("^NAME=", os_release, value = TRUE))
  os_version <- sub('^VERSION_ID="?([^"]*)"?$', "\\1", grep("^VERSION_ID=", os_release, value = TRUE))
  inla_os <- paste0(os_name, "-", os_version)

  # The locked INLA version has no Ubuntu 24.04 build (Posit Cloud runs
  # 24.04). The 22.04 build was checked on Posit Cloud in December 2026.
  if (inla_os == "Ubuntu-24.04") {
    inla_os <- "Ubuntu-22.04"
  }

  message("Installing INLA binary for ", inla_os)
  inla.binary.install(os = inla_os)
}

test_data <- data.frame(y = rnorm(20))
test_fit <- inla(y ~ 1, data = test_data)
stopifnot(!is.null(test_fit$summary.fixed))
message("Setup complete: INLA ", packageVersion("INLA"), " runs on this machine.")
