# Dependencies and future execution

Four shared COVID R/Stan files are copied unchanged under src/historical/ with coauthor release clearance; the rat-tumor/part3 instructional copies remain ignored pending source-rights verification. No tested2020environment lockfile exists. Required packages observed: rstan,readxl,knitr,broom,gridExtra,tidyverse,foreign,ggplot2,dplyr,lubridate; all are locally available during this preparation. No installation or sampling was performed.

Inspection order: read docs/MODEL.md and LIMITATIONS.md; inspect Project.Rmd and principal covid19.stan; compare cached final HTML to its source; inspect alternate sources separately. Current Rmd/Stan syntax checks are not successful statistical reproduction. Modern Stan accepts the principal model but rejects the negative-binomial variant. Compiled RDS objects are version/platform dependent and are not posterior draws.

Future execution requires authorization, data clearance, a verified workbook snapshot, an isolated output directory, and reviewed Windows paths. Only then could Project.Rmd/principal covid19.stan be executed as a new run with R/session/package/compiler versions and full diagnostics saved. Do not Run All or fit the unsuccessful variant as part of release preparation. Never overwrite the original cached figures/reports.
