library(fixest)
library(gtsummary)
library(readr)
library(modelsummary)
#data <- read_csv("rpret_1000.csv")
data <- read_csv("rtest_1001.csv")



## Simple PanelOLS

last_model = feols(rgdpna_growth_rate ~ avh_growth_rate + emp_growth_rate + cn_growth_rate + treated  |                    ## Other controls
                     countrycode + year, 
                   data = data)



modelsummary(
  list(
    "TWFE Real GDP growth rate" = last_model
  ),
  stars = c('*' = .1, '**' = .05, '***' = .01),
  fmt = 3,  # decimals
  statistic = "({std.error})",
  gof_omit = "IC|Log|Adj"  # hide clutter
)

# This model to test if pre-trend exists

mod_twfe = feols(rgdpna_growth_rate ~ i(year_offset, treated, ref = -2) + ## Our key interaction: time × treatment status
                   avh_growth_rate + emp_growth_rate + cn_growth_rate + treated  |                    ## Other controls
                   countrycode + year,                             ## FEs
                 cluster = ~countrycode,                          ## Clustered SEs
                 data = data)

summary(mod_twfe, cluster = ~countrycode)


iplot(mod_twfe, 
      xlab = 'Time to treatment',
      main = 'Event study: Staggered treatment (TWFE)')


# descriptive statistics
summary(data[, (ncol(data)-4):ncol(data)])




## This model from placebo
# mod_sa = feols(rgdpna_growth_rate ~ sunab(fake_year, year) + ## The only thing that's changed
#                  avh_growth_rate + emp_growth_rate + cn_growth_rate + treated  |                    ## Other controls
#                  countrycode + year,                             ## FEs
#                cluster = ~countrycode,                          ## Clustered SEs
#                data = data)
# 

# modelsummary(
#   list("Model 1" = mod_sa),
#   stars = TRUE
# )

