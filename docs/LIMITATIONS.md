# Original errors and limitations — preserve history

- Early teta_i=y/9*n multiplies by population; it is not y/(9*n). Do not publish its inflated rate plots as valid findings.
- dgamma(x,shape,1/beta) passes1/beta as rate, not scale. The report’s posterior rate constant also changes3123.42076to13123.42076 without explanation. Original density outputs are not corrected silently.
- The report says235countries; main workbook has234locations, alternate179. Population source/date, WHO extraction timestamp and stated February9–November9 exposure are not independently reconstructable from an imported Total Deaths column alone.
- covid19_neg_bin.stan fails the current parser at integer-array subtraction. Its likelihood also does not use theta. This is not a successful fitted overdispersed alternative or validated comparison. ratTumor.stan is a separate instructional example, not a mortality replication.
- Prose says2000warmup, but cached output records1000warmup per chain. Use cached run metadata.
- Four-thousand retained historical samples and split Rhat plots do not prove complete convergence/predictive validity; raw draws and other diagnostics are missing. No implemented500-sample predictive experiment or forecast validation was found.
- Reporting differences, exchangeability, heterogeneous exposure, absent age/time covariates, case/death ascertainment and population-vintage uncertainty limit interpretation. No clinical, causal or excess-mortality conclusion.

All original14files and their scientific outputs remain unchanged locally. Future corrected analyses must be labeled as new records, not replacements for historical results.
