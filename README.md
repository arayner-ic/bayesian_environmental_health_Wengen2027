# Bayesian Modelling for Environmental Health Workshop
# 18th Swiss Epidemiology Winter School in Wengen, Switzerland 2027

## Introduction

GitHub repo through which we're developing and sharing materials for the Bayesian Modelling for Environmental Health Workshop, taking place in person during the 18th Swiss Epidemiology Winter School in Wengen, Switzerland 18th – 23rd January 2027.

The material here builds from Columbia University's [SHARP: Bayesian Modeling for Environmental Health Workshop](https://github.com/sparklabnyc/sharp_bayesian_environmental_health_2026).

## Notes for attendees

The workshop will be a series of lectures and interactive supervised lab sessions. We hope it's informative and fun!

We will be using `Posit (RStudio) Cloud`, which assumes knowledge of `R` and `RStudio`. We will also ask you to pull the final versions of the `GitHub` repo to your Cloud account. The basics of doing this are in a previously-created guide found via [another guide repo](https://github.com/rmp15/rstudio_cloud_tutorial/tree/main).

This workshop is written partly in [`NIMBLE`](https://r-nimble.org/). There are also several elements later on in [`R-INLA`](https://www.r-inla.org/).

Below is the set of lectures and labs to follow throughout the three days:

### Day 1 (January 18th 2027)

| Time | Activity |
|------------------------------------|------------------------------------|
| 8:15 - 9:00 | [Principles of Bayesian statistics](/lectures/principles_of_bayesian_statistics/principles_of_bayesian_statistics.qmd) (Lecture) |
| 9:00 - 10:00 | [Principles of Bayesian statistics](/labs/principles_of_bayesian_statistics/principles_of_bayesian_statistics.qmd) (Lab) |
| 10:00 - 10:15 | Coffee Break |
| 10:15 - 11:15 | [Bayesian workflow](/lectures/bayesian_workflow/bayesian_workflow.qmd) (Lecture) |
| 11:15 - 12:15 | [Bayesian workflow](/labs/bayesian_workflow/bayesian_workflow.qmd) (Lab) |
| 12:15 - 16:30 | Ski/lunch break |
| 16:30 - 17:30 | [Priors](/lectures/priors/priors.qmd) (Lecture) |
| 17:30 - 18:30 | [Priors](/labs/priors/priors.qmd) (Lab) |

### Day 2 (January 19th 2027)

| Time | Activity |
|------------------------------------|------------------------------------|
| 8:15 - 9:00 | [Hierarchical modelling](/lectures/hierarchical_modelling/hierarchical_modelling.qmd) (Lecture) |
| 9:00 - 10:00 | [Hierarchical modelling](/labs/hierarchical_modelling/hierarchical_modelling.qmd) (Lab) |
| 10:00 - 10:15 | Coffee Break |
| 10:15 - 11:15 | [Regression with non-linear terms](/lectures/non_linear_regression/non_linear_regression.qmd) (Lecture) |
| 11:15 - 12:15 | [Regression with non-linear terms](/labs/non_linear_regression/non_linear_regression.qmd) (Lab) |
| 12:15 - 16:30 | Ski/lunch break |
| 16:30 - 17:30 | [Spatial and spatio-temporal modelling](/lectures/spatial_and_spatiotemporal_modeling/spatial_and_spatiotemporal_modeling.qmd) (Lecture)  |
| 17:30 - 18:30 | [Spatial and spatio-temporal modelling](/labs/spatial_and_spatiotemporal_modeling/spatial_and_spatiotemporal_modeling.qmd) (Lab)|

### Day 3 (January 20th 2027)

| Time | Activity |
|------------------------------------|------------------------------------|
| 8:15 - 9:00 | [INLA and R-INLA](/lectures/inla/inla.qmd) (Lecture) |
| 9:00 - 10:00 | [INLA and R-INLA](/labs/inla/inla.qmd) (Lab) |
| 10:00 - 10:15 | Coffee Break |
| 10:15 - 11:15 | [Advanced environmental modelling](/lectures/advanced_models/advanced_models.qmd) (Lecture) |
| 11:15 - 12:15 | [Advanced environmental modelling](/labs/advanced_models/advanced_models.qmd) (Lab) |
| 12:15 - 13:15 | Lunch break |
| 13:15 - 15:15 | Hands-on tutorial |

## Notes for those working on the repo

### Using `pre-commit`

Run `pre-commit install` to install the hooks. You now won't be able to commit until you pass the hooks. These (among other things) automatically format files and prevent us from committing ugly code. For more details, see the main [docs](https://pre-commit.com/) and the `R` [docs](https://lorenzwalthert.github.io/precommit/).

### Using `renv`

`renv` maintains consistency between users' `R` environments. Run `renv::restore()` and the environment will be downloaded into the repository based on the `renv.lock` file. If you want to add a packages to the lockfile, install the package and then run `renv::snapshot()`. It is important to first make sure you are using the same R version as is detailed in the `renv.lock` file, before running `renv::restore()`. For more details, see the [docs](https://rstudio.github.io/renv/articles/renv.html).

### Setting up on `Linux` and `Posit Cloud` 

When working on a Linux machine you need to manually set the correct `R-INLA` binary for your distribution. This includes when setting up the repository as a `Posit Cloud` project. Run `source("setup.R")` instead of `renv::restore()`, this script checks the R version, restores the renv and sets the `R-INLA` binary for your Linux distribution. If the short test fit fails, you may need to check your OS type and set interactively via `INLA::inla.binary.install()` (or `INLA::inla.binary.install(os = "Ubuntu-22.04")`). It is important to first make sure you are using the same R version as is detailed in the `renv.lock` file, before running `source("setup.R")`. For more details, see the [docs](https://www.r-inla.org/download).

### Using `Quarto` for presentations

Quarto is pretty cool. We won't bore you, but have a look at the [docs](https://quarto.org/docs/guide/). Here, we're using it for [presentations](https://quarto.org/docs/presentations/revealjs/). It's designed by the folks at `RStudio`, so you `R` folk will be happy. Make a `.qmd` file and run `quarto render *.qmd` to generate the `html`, which you can open in browser. We can get fancy and import our own `css` to have a consistent theme for out presentations.

## Other material

<https://gkonstantinoudis.github.io/teaching/>\
<https://github.com/sparklabnyc/resources/wiki>
