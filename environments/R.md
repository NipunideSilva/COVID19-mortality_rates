# R/Stan environment and usage

The historical environment was not locked. Imports include `rstan`, `readxl`, `knitr`, `broom`, `gridExtra`, `tidyverse`, `foreign`, `ggplot2`, `dplyr` and `lubridate`; this is an inventory, not a tested compatibility specification. RStan also needs a compatible C++ toolchain.

Start with [MODEL.md](../docs/MODEL.md) and [LIMITATIONS.md](../docs/LIMITATIONS.md), then inspect `src/historical/R/Project.Rmd` and `src/historical/stan/covid19.stan`. Keep the alternate/report sources separate. The principal Stan source passed a later syntax check; the negative-binomial variant failed. Parsing does not reproduce posterior inference.

Execution requires the unavailable workbook snapshot, verified exposure/population definitions, compatible package/compiler versions and portable paths in a separate working copy. Knit or fit only after those prerequisites are resolved; record session versions, input hashes, draws, divergences, treedepth, energy and predictive/sensitivity diagnostics in a new output directory. Do not overwrite historical figures. The repository has no turnkey fitting command because required data and a tested environment are absent.

Compiled RDS objects are platform/version dependent and are not posterior draws. No fresh sampling or corrected analysis is represented by the included outputs.
