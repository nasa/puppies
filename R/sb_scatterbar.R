###################################
#
# sb_scatterbar.R
# Author: Paul Thomas Britton
#
# depends: sb_logaxiscalc.R, sb_barcolor.R, cf_colorfreq.R, metatools
###################################


bar_margin_text <- function(btext, o) {
	mtext(
		text = btext,
		font = 2,
		side = switch(o, 4, 1),
		line = switch(o, 1, 3),
		cex  = 1
	)
}

data_margin_text <- function(dtext, o) {
	mtext(
		text = dtext,
		font = 2,
		side = switch(o, 1, 4),
		line = switch(o, 3, 1),
		cex  = 1
	)
}

draw_grid <- function(grid_marks, col = "gray") {
	abline(v = grid_marks[[1]],
	       lwd = 1.2,
	       lty = 1,
	       col = col
	)
	abline(h = grid_marks[[2]],
	       lwd = 1.2,
	       lty = 1,
	       col = col
	)
}

calc_coord <- function(d, o, p, l) {
	half <- l / 2
	count <- length(d)
	mid <- rep(p, count)
	mid0 <- mid - half
	mid1 <- mid + half
	x0 <- switch(o, d, mid0)
	y0 <- switch(o, mid0, d)
	x1 <- switch(o, d, mid1)
	y1 <- switch(o, mid1, d)
	return(list("x0" = x0, "y0" = y0, "x1" = x1, "y1" = y1))
}


#
# monolithic helper function for lower level R plot functions
#
# helps set plot.window, axis, title, margins etc.
# then draws the scatterbars
#
scatterbar <- function(...,
		       o = 2,
		       main = "Title",
		       box = "TRUE",
		       mar = c(5, 3.5, 3, 2),
		       dtext, # = "data-axis",
		       btext, # = "bar-axis",
		       grid = "FALSE",
		       border = 0.5,
		       lim,
		       marks, # data axis mark locations
		       marks.by = 1, # if log = TRUE, then by orders of magnitude
		       marks.lab = marks,
		       log = TRUE,
		       lab, # bar labels
		       l = 0.25,
		       w = 0.5,
		       col = gfreq(0, 0.8),
		       grid.col = "gray",
		       envir = parent.frame(1)
) {
	if (warnifnot(o == 1 || o == 2, kind = "range"))
		stop("\"o\" can only be 1 or 2.")

	X <- complete_names(lst = capture_expression(...), envir = envir)
	M <- length(X)
	if (warnif(M < 1, kind = "missing"))
		stop("At least one numeric vector is required.")
	
	plot.new() # create a new plot

	par(mar = mar) # set margins

	if (box) box() # put a border around the plot

	title(main = main) # put the main title

	# determine data limits
	UX <- unlist(X)
	dlim <- c(min(UX), max(UX))

	# determine data axis range limits
	if (missing(lim)) {
		if (log) lim <- calc_log_range(dlim)
		else lim <- dlim
	}
	else if (warnif(dlim[1] < lim[1] || dlim[2] > lim[2], kind = "range"))
		warning("Some data cannot be displayed. Increase lim to avoid this.")

	# determine the bar axis range
	blim <- c(1 - border, M + border)

	# "y" for log scale vertical bars and "x" for log scale horizontal bars
	if (log) {
		logaxis <- switch(o, "x", "y")
		if (warnif(lim[1] <= 0, kind = "range"))
			warning("Non-positive lower limit with log scale.")
	}
	else logaxis <- ""

	# set the plot window according to the logaxis scale, x-axis and y-axis
	# specifications determined above
	plot.window(log = logaxis,
		    xlim = switch(o, lim, blim),
		    ylim = switch(o, blim, lim)
	)

	# x-axis and y-axis margin labels
	if (! missing(btext)) bar_margin_text(btext, o)
	if (! missing(dtext)) data_margin_text(dtext, o)


	# place marks and labels on the bar-axis
	if (missing(lab)) lab <- names(X)
	axis(
		side	= switch(o, 2, 1),
		at	= 1:M,
		labels	= lab,
		# 0 = always parallel
		las	= 0
	)

	# calculate data axis marks if unspecified
	if (missing(marks)) {
		if (log) marks <- seq.log(a = lim[1], b = lim[2], by = marks.by)
		else marks <- seq(floor(lim[1]), ceiling(lim[2]), by = marks.by)
	}

	# check for invalid data axis marks on a log scale
	# probably should sort the marks to ensure the smallest value appears first
	if (warnif(log && marks[1] <= 0, kind = "range"))
		warning("Non-positive marks cannot be placed on a log scale.")

	# place marks and labels on the data-axis
	axis(
		side = switch(o, 1, 2),
		at = marks,
		labels = marks.lab,
		# 1 = always horizontal
		las = 1
	)

	# draw grid
	if (grid) draw_grid(switch(o, list(marks, 1:M), list(1:M, marks)), grid.col)

	for (pos in 1:M) {
		data <- X[[pos]]
		bars <- calc_coord(d = data, o, p = pos, l)
		with(bars, segments(x0, y0, x1, y1, lwd = w, col(data)))
	}
}
