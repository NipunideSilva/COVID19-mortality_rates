functions {
  // not used on this problem
}

data {
  int<lower=0> N;  // number of data points
  int<lower=0> y[N]; // number of deadths
  int<lower=0> n[N]; //population
}


transformed data {
  // not used  
}

parameters {
  // re-parameterized as per Gelman in Chap 5
    
  //real<lower=1>kappa;    // alpha + beta
  vector<lower=0,upper=1>[N] theta;
    real<lower=0> alpha;
    real<lower=0> beta;
 
}


transformed parameters {
  

  
  //real<lower=0,upper=1> phi;  // alpha/(alpha+beta)
  
  //phi = alpha/(alpha+beta);
  //beta=kappa-phi;
  //alpha=kappa*phi;
  //lamda=2*theta;
}


model {
  real lambda[N];
  for(i in 1:N)
  {
    lambda[i]=n[i]*theta[i]*9;
  }
  y~ poisson(lambda);  // likelihood
  
  theta ~gamma(alpha,beta);  // prior
 // kappa ~ uniform(0.5,1.5);  // hyperprior --powerlaw with exponent -2.5
   alpha ~ normal(0,1);
  beta ~ normal(3000,1000);
  
}

generated quantities {
}
