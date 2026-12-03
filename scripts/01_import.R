# ==============================================================================
# Packages
# ==============================================================================

# un-comment install.packages() to download packages
# install.packages("tidyverse")

library(tidyverse)

# ==============================================================================
# Import Data
# ==============================================================================

# Import college scorecard data ------------------------------------------------
# expect 6278 rows, 3379 columns
college_scorecard <- read_csv("data/institutional_data_10-29-2026.csv")

# three checks
dim(college_scorecard)
names(college_scorecard)
summary(college_scorecard)


# Import NJAC pitching totals --------------------------------------------------
njac_totals <- read_csv("data/pitching_totals_11-2-2026.csv")

# three checks
dim(njac_totals)
names(njac_totals)
summary(njac_totals)

write_csv(njac_totals, "app/data/njac_totals.csv")

