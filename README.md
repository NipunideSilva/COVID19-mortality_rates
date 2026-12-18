# Hierarchical Bayesian Modeling of COVID-19 Mortality

**Collaborative graduate Bayesian Statistics coursework, Fall 2020.** Nipuni de Silva, Thevasha Sathyakumar and Dinuka de Silva completed this final project with course instructor **Dr. Joe Skufca**. It studies population-adjusted reported death counts through hierarchical modeling and historical R/Stan inference.

## Research question and methodology

The main workbook contains 234 country/area/territory records. The implemented model uses a Poisson likelihood with population × nine-month exposure, a Gamma distribution for location rates and positive-constrained Normal hyperpriors:

$$
y_j\mid\theta_j\sim\operatorname{Poisson}(9n_j\theta_j),\qquad
\theta_j\sim\operatorname{Gamma}(\alpha,\beta).
$$

Gamma uses shape/rate. The source constrains rates to [0,1], with `alpha ~ Normal(0,1)` and `beta ~ Normal(3000,1000)` on positive support. These are historical implementation choices, not independently validated epidemiological assumptions. [Model notes](docs/MODEL.md) distinguish hierarchical and earlier moment-matched calculations.

## Shared contributions

Research design, model formulation, priors/likelihood, R/Stan implementation, posterior/MCMC analysis, diagnostics, visualization and report preparation were shared. Individual data acquisition/preprocessing responsibilities are not established.

**Name discrepancy:** the original report credits “Thevasha Sathiyakumar”; the current acknowledgment uses **Thevasha Sathyakumar**, the spelling confirmed by Nipuni. Historical report and source text are preserved. See [attribution and rights](docs/ATTRIBUTION_AND_RIGHTS.md).

## Historical findings and limitations

Cached RStan output records four NUTS chains with 2,000 iterations each, 1,000 warmup iterations each and 4,000 retained draws in total. Original figures include split-Rhat diagnostics, a USA rate trace and a posterior histogram.

![Historical USA rate posterior](results/figures/usa-posterior-distribution.png)

The histogram is an original model-specific historical output, not a current mortality forecast or individual clinical risk. Tiny values printed as 0.00 are rounded, rather than zero posterior estimates.

Early rate/density expressions contain errors; the negative-binomial alternative is unsuccessful. Posterior draws and complete convergence/sensitivity/predictive diagnostics are unavailable. The report's 235-country statement differs from the 234-row main workbook. [Historical records](docs/HISTORICAL_RESULTS.md) and [limitations](docs/LIMITATIONS.md) retain these discrepancies. No excess-mortality, causal, clinical-performance or quantitative model-comparison result is claimed.

## Data availability and usage

Workbooks are excluded because their provenance and redistribution terms remain unresolved. WHO's historical dashboard is cited for deaths, but extraction date, population vintage and exact exposure window are not recoverable from the available records. The saved RDS objects are compiled Stan models, not fitted posterior chains; they are not distributed.

The repository includes four unchanged shared Rmd/Stan sources, three original figures and documentation. Inspect them alongside [environment and usage notes](environments/R.md); data gaps, legacy paths and the failed alternative prevent a complete clean-checkout reproduction. Instructional third-party examples are excluded. No model has been refitted for this documentation.

## Resources

- [Artifact inventory and figure provenance](docs/ARTIFACTS.md).
- [Data schema and provenance](data/README.md).
- [Website case study](https://nipunidesilva.github.io/projects/hierarchical-bayesian-mortality-modeling/).

No project-wide license or dataset-reuse permission is inferred. Shared code/figure permission does not extend to excluded datasets or instructional materials.
