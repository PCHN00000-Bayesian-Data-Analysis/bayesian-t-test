data {
  int<lower=0>  N;
  array[N] int  group;
  array[N] real y;
}

parameters {
  real                   nu;
  array[2] real          mu;
  array[2] real<lower=0> sigma;
}

model {
  // priors
  mu    ~ normal(mean(y),1000*sd(y));
  sigma ~ uniform(0,1000*sd(y));

  // likelihood
  y ~ student_t(mu[group], sigma[group], nu);
}

generated quantities {
    real mean_diff = mu[1] - mu[2];
    real eff_size  = mean_diff / sqrt((sigma[1]^2 + sigma[2]^2)/2);
}
