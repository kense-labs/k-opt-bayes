namespace opt_bayes_core;

import std;

inline fn ucb_score(mu: f64, sigma: f64, kappa: f64) -> f64 {
    return mu + kappa * sigma;
}
