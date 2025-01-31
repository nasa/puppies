###################################
#
# sb_barcolor.R
# Author: Paul Thomas Britton
#
# depends: mt_*.R, cf_colorfreq.R
###################################

#
# gfreq() and cfreq() - grayfreq and colorfreq function factories
#

#
# ld = value in [0, 1] representing the lowest density shade
# hd = value in [0, 1] representing the highest density shade
#
# 0 = "black", 1 = "white"
#
gfreq <- function(ld = 1, hd = 0)
	function(x) grayfreq(x, ld, hd)

#
# hd = character string name or "#rrggbb" format representing the highest density color
# ld = character string name or "#rrggbb" format representing the lowest density color
# where rr, gg, bb are whole numbers in 0:255 but represented as in #00:#FF in hex
#
cfreq <- function(ld = "gray", hd = "darkblue")
	function(x) colorfreq(x, ld, hd)
