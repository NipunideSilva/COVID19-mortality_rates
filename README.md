# Hierarchical Bayesian Modeling of COVID-19 Mortality

**Collaborative graduate Bayesian Statistics coursework, Fall 2020 (final project, November 2020).** Nipuni de Silva collaborated with Thevasha and Dinuka. The project credits Nipuni de Silva, Dinuka de Silva and Thevasha Sathyakumar; Nipuni has confirmed the full report names and coauthor clearance for shared code/figures. Future collaborator invitations are not a release requirement.

This historical project estimates population-adjusted mortality-rate parameters from reported death counts. It is graduate coursework, not independent doctoral research, clinical advice, excess-mortality analysis or causal inference.

## Shared contributions

Research design; hierarchical model formulation; prior/likelihood selection; R/Stan implementation; posterior/MCMC analysis; diagnostics; scientific visualization; and report preparation were shared. Nipuni’s responsibility for data acquisition/preprocessing is unconfirmed. Do not assign exclusive code, figure or experimental ownership.

## Data and model

The inspected main workbook has234country/area/territory rows; the report’s235-country statement is inconsistent. A179-row alternate workbook has no established purpose. WHO’s historical dashboard/table is cited, but extraction date, population vintage, exact aggregation window and redistribution terms require verification. Workbooks are excluded pending data clearance.

The principal implementation models y_j~Poisson(9*n_j*theta_j), theta_j~Gamma(alpha,beta), with positive alpha/beta, theta in[0,1], alpha~Normal(0,1), beta~Normal(3000,1000). Exposure is population×nine months. The rate is per person-month under that assumption, not case-fatality risk or an individual prognosis. See [model notes](docs/MODEL.md).

## Historical inference and findings

Cached RStan output records NUTS, four chains,2,000iterations each,1,000warmup each and4,000retained draws in total. Original diagnostic/posterior figures include split Rhat, a USA parameter trace and its histogram. They are historical run records, not newly validated epidemiological estimates. Saved RDS files contain compiled stanmodel objects, not posterior draws.

Early rate/density formulas contain errors. The negative-binomial alternative is unsuccessful and fails the current parser. No posterior-predictive forecast, causal conclusion or clinical performance is claimed. See [historical limitations](docs/LIMITATIONS.md).

## Organization and inspection

- [docs/MODEL.md](docs/MODEL.md): inspected likelihood, priors and units.
- [docs/HISTORICAL_RESULTS.md](docs/HISTORICAL_RESULTS.md): cached inference and run provenance.
- [docs/LIMITATIONS.md](docs/LIMITATIONS.md): original errors and unfinished variants.
- [data/README.md](data/README.md): schema/source/privacy limitations; no workbook published.
- [environments/R.md](environments/R.md): package inventory and future run order.
- [docs/ATTRIBUTION_AND_RIGHTS.md](docs/ATTRIBUTION_AND_RIGHTS.md): shared roles and redistribution gates.
- [docs/RELEASE_CANDIDATE.md](docs/RELEASE_CANDIDATE.md): exact authorized public allowlist and excluded-material inventory.

All14 original files remain unchanged at their original locations and are ignored. Four byte-preserved shared COVID Rmd/Stan sources and three original figures are cleared for the candidate under src/historical/ and results/figures/. The instructional Project_part3.Rmd and ratTumor.stan copies remain ignored pending third-party provenance; workbooks, original HTML and compiled RDS are excluded. No analysis, sampling, installation or silent correction of original results was performed. The corresponding portfolio case study documents these same historical limitations.

**Course attribution:** Collaborative graduate coursework in Fall 2020 by Nipuni de Silva, Thevasha Sathyakumar and Dinuka de Silva, with course instructor Dr. Joe Skufca. The historical report spells Thevasha’s surname “Sathiyakumar”; the current acknowledgment follows the name confirmed by Nipuni. Dataset and instructional-material redistribution rights remain unconfirmed, so those materials are excluded.
