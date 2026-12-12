## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(slate)

## ----simulate-----------------------------------------------------------------
set.seed(1010)
sim_slate <- slate_sim_data(nsample=50, feature_group=rep(1:10, rep(10,10)))
str(sim_slate)


## ----fit_slate----------------------------------------------------------------
fit <- slate(Y=sim_slate$Y, Zt=sim_slate$Zt, surv_covar=sim_slate$surv_covar,
            surv_time=sim_slate$surv_time, 
            surv_event=sim_slate$surv_event, alpha=1, lambda=.4) #alpha=.5, lambda=1.2)

summary(fit)

## ----fit_grid-----------------------------------------------------------------

alpha_grid <- c((3:1)/3)
nlambda <- 3
lambda_frac <- exp(seq(log(1),
                       log(.1),
                       length.out = nlambda))

fit_grid <- slate_grid(Y=sim_slate$Y, Zt=sim_slate$Zt, surv_covar=sim_slate$surv_covar,
                      surv_time=sim_slate$surv_time, 
                      surv_event=sim_slate$surv_event,  
                      alpha_grid, lambda_frac, maxiter=35)
names(fit_grid)
dim(fit_grid$grid)


## ----best_fit-----------------------------------------------------------------

fit_best <- slate_best_fit(fit_grid)
summary(fit_best)


