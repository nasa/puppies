###################################
#
# cf_colorfreq.R
# Author: Paul Thomas Britton
#
# depends: cf_rgbfreq.R
###################################


#
# col = character strings that represent colors, for example:
#	"black", "darkorange", "red", etc.
#	or character strings of hexedecimal representations "#rrggbb"
#
colorfreq <- function(x, col1, col2) rgbfreq(x, col2rgb(col1), col2rgb(col2))
