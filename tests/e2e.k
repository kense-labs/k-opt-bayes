import std;
import math;
import opt_bayes from "..";

fn main() {
    let mu = [1.0, 0.8, 0.5];
    let sd = [0.1, 0.5, 0.2];
    let exploit = opt_bayes::suggest_next(mu[..], sd[..], 0.0);
    assert(exploit.ok && exploit.best_index == 0);
    let explore = opt_bayes::suggest_next(mu[..], sd[..], 2.0);
    assert(explore.ok && explore.best_index == 1 && abs(explore.best_ucb - 1.8) < 1.0e-12);

    let bad = opt_bayes::suggest_next(mu[..], sd[..], -0.5);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_bayes::bayes_diagnostic(bad.rc) == "invalid candidate arrays or negative kappa");

    let neg_sd = [0.1, -0.2, 0.2];
    let b2 = opt_bayes::suggest_next(mu[..], neg_sd[..], 1.0);
    assert(!b2.ok && b2.rc == 2);
    assert(opt_bayes::bayes_diagnostic(0) == "ok");
    assert(opt_bayes::bayes_diagnostic(2) == "negative posterior standard deviation");
    print("E2E OK");
}
