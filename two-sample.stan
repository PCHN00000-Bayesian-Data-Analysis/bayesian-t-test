data {
  int<lower=0>  N;
  array[N] int  group;
  array[N] real y;
}

parameters {
  array[2] real mu;
  real<lower=0> sigma;
}

model {
  // priors
  mu    ~ normal(mean(y),1000*sd(y));
  sigma ~ uniform(0,1000*sd(y));

  // likelihood
  y ~ normal(mu[group], sigma);
}

generated quantities {
    real mean_diff = mu[1] - mu[2];
    real eff_size  = mean_diff / sigma;
}
