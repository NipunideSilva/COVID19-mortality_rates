# Inspected hierarchical formulation

Reported death counts: y_j~Poisson(9*n_j*theta_j). The principal Stan source uses theta_j~Gamma(alpha,beta), alpha~Normal(0,1), beta~Normal(3000,1000), with alpha,beta>0 and theta_j constrained to[0,1]. Gamma uses shape/rate. The constraints are part of the historical implementation, not an independently justified physical probability bound.

The earlier moment-matched prior gives alpha≈0.05775411,beta≈3123.421 in cached output. It is data-derived across heterogeneous populations, not an external clinical prior. A report variant states different hyperpriors; do not merge it into the inspected principal model.

The conjugate fixed-hyperparameter algebra gives Gamma(alpha+y_j,beta+9*n_j) in shape/rate form, but the original density code/prose is inconsistent (see LIMITATIONS.md). This documentation is explanatory; no historical result was corrected or rerun. Sampling uses RStan’s NUTS/Hamiltonian MCMC. generated quantities is empty, so a fitted posterior-predictive forecast is not implemented.
