###################################
#
# sb_whisker.R
# Author: Paul Thomas Britton
#
# depends: sb_scatterbar.R
###################################


whisker <- function(at, o = 2, col = "black", l = 0.4, w = 2.5, pos = 1) {
	if (is.null(dim(at)))
		dim(at) <- switch(o, c(length(at), 1), c(1, length(at)))
	d <- dim(at)
	M <- d[1]
	N <- d[2]

	nb <- switch(o, M, N)

	# if col is not a matrix or if the dimensions are identical to the at matrix
	# then recycle elements of col into a correctly dimensioned matrix
	if (is.matrix(col)) { if(any(d != dim(col)))
		col <- switch(o, matrix(col, M, N, byrow = TRUE), matrix(col, M, N))
	}
	else col <- switch(o, matrix(col, M, N, byrow = TRUE), matrix(col, M, N))

	x0 <- list()
	x1 <- list()
	y0 <- list()
	y1 <- list()
	for (i in 1:nb) {
		wh <- calc_coord(d = switch(o, at[i, ], at[, i]), o, p = i, l)
		tmpcol <- switch(o, col[i, ], col[, i])

		with(wh, segments(x0, y0, x1, y1, lwd = w, tmpcol))

		x0[[i]] <- wh$x0
		x1[[i]] <- wh$x1
		y0[[i]] <- wh$y0
		y1[[i]] <- wh$y1
	}

	coords <- switch(o,
			 list("x0" = do.call(rbind, x0),
			      "x1" = do.call(rbind, x1),
			      "y0" = do.call(rbind, y0),
			      "y1" = do.call(rbind, y1)),
			 list("x0" = do.call(cbind, x0),
			      "x1" = do.call(cbind, x1),
			      "y0" = do.call(cbind, y0),
			      "y1" = do.call(cbind, y1))
	)
	return(coords)
}


calc_opos <- function(wh, o, pos, offset) {
	# determines which endpoint the text is attached
	x <- switch(pos, wh$x0, wh$x1)
	y <- switch(pos, wh$y0, wh$y1)

	# compute offset coordinates for the appropriate coordinate
	l <- switch(o, wh$y1 - wh$y0, wh$x1 - wh$x0)
	nudge <- l * offset
	direction <- switch(pos, -1, 1)
	if (o == 1) y <- y + nudge * direction
	else x <- x + nudge * direction

	return(list("x" = x, "y" = y))
}

wtext <- function(wh, o = 2, pos = 1, offset = 0.05, text, col = "black", cex = 1, 
		  adj = c(switch(pos, 1, 0), 0.5), srt = switch(o, 45, 0), ...) {

	d <- dim(wh$x0)
	M <- d[1]
	N <- d[2]

	# if col is not a matrix or if the dimensions are identical to the at matrix
	# then recycle elements of col into a correctly dimensioned matrix
	if (is.matrix(col)) { if(any(d != dim(col)))
		col <- switch(o, matrix(col, M, N, byrow = TRUE), matrix(col, M, N))
	}
	else col <- switch(o, matrix(col, M, N, byrow = TRUE), matrix(col, M, N))

	xyo <- calc_opos(wh, o, pos, offset)

	text(
		x	= xyo$x,
		y	= xyo$y,
		labels	= text,
		col	= col,
		cex	= cex,
		adj	= adj,
		srt	= srt,
		...
	)
}
