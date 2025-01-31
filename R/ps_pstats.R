#
# ps_pstats.R
# Author: Paul Thomas Britton
#
# depends: ps_psummary.R
###################################

#samplemode <- function(x) {
#  ux <- unique(x)
#  ux[which.max(tabulate(match(x, ux)))]
#}
#

# mode
#mo <- function(x) {
#	den <- density(x)
#	return(max(den$y))
#}

fif <- function(x) as.numeric(quantile(x, 0.05))
nfi <- function(x) as.numeric(quantile(x, 0.95))
ef <- function(x) nfi(x) / median(x)
mc <- function(x) length(x[x < mean(x)]) / length(x)

