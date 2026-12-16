# Run once after cloning: source("setup.R")

renv::restore(prompt = FALSE)

library(INLA)

# The inla binary bundled in the INLA package often fails on Linux, so on
# Linux we replace it with the build for this distribution.
if (inla.os.type() == "linux") {
  os_release <- readLines("/etc/os-release")
  os_name <- sub('^NAME="?([^"]*)"?$', "\\1", grep("^NAME=", os_release, value = TRUE))
  os_version <- sub('^VERSION_ID="?([^"]*)"?$', "\\1", grep("^VERSION_ID=", os_release, value = TRUE))
  inla_os <- paste0(os_name, "-", os_version)

  message("Installing INLA binary for ", inla_os)
  inla.binary.install(os = inla_os)
}

test_data <- data.frame(y = rnorm(20))
test_fit <- inla(y ~ 1, data = test_data)
stopifnot(!is.null(test_fit$summary.fixed))
message("Setup complete: INLA ", packageVersion("INLA"), " runs on this machine.")
