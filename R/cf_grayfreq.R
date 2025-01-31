###################################
#
# cf_grayfreq.R
# Author: Paul Thomas Britton
#
# depends: cf_shade.R
###################################

# 0 = black
# 1 = white
grayfreq <- function(x, g1, g2) gray(shade(x, g1, g2))

