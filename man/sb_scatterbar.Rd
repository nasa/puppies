\name{scatterbar}
\alias{scatterbar}
\alias{gfreq}
\alias{cfreq}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{ Make Scattered Bar Plots }

\description{
	A programmable way to plot sample data or simulation results.
	\code{scatterbar} is, by design, a monolithic wrapper function for
	using many of the functions in the \code{graphics} package. It has
	the ability to programmatically produce updated scattered bar plots
	based on changes to model structure or data inputs.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}

\usage{
scatterbar(..., o = 2, main = "Title", box = "TRUE", mar = c(5, 3.5, 3, 2),
   dtext, btext, grid = "FALSE", border = 0.5, lim, marks, marks.by = 1,
   marks.lab = marks, log = TRUE, lab, l = 0.25, w = 0.5, col = gfreq(0, 0.8),
   grid.col = "gray", envir = parent.frame(1))
gfreq(ld = 1, hd = 0)
cfreq(ld = "gray", hd = "darkblue")
}

%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{\dots}{an arguments list of numeric vectors to be displayed as
	  scattered bars.}
  \item{o}{orientation value. \code{1} represents horizontal scattered bars
	  comprised of short vertical segments. \code{2} represents vertical
	  scattered bars.}
  \item{main}{text for the main title}
  \item{box}{a logical indicating a call to \code{graphics::box}.}
  \item{mar}{margin vector to be passed to \code{graphics::par}.}
  \item{dtext}{data axis text label. data are represented as short data line segments}
  \item{btext}{bar axis text label. bars are groups of data represented by
  	groups of short data line segments.}
  \item{grid}{logical indicating if a grid should be drawn}
  \item{border}{may remove this in favor of calculating based on \code{l} or 'gap'}
  \item{lim}{data range limits}
  \item{marks}{data axis marks. auto calculated if missing}
  \item{marks.by}{auto calculate option for data axis marks.}
  \item{marks.lab}{manual text label option for data axis marks.}
  \item{log}{logical indicating if the data axis scale is logarithmic}
  \item{lab}{character vector of labels for each bar of data}
  \item{l}{data line segment length. future: replace with 'gap' distance between bars.}
  \item{w}{data line segment width}
  \item{col}{data line segment color. can be a color function of data vectors.
  	see details.}
  \item{grid.col}{grid color if \code{grid = TRUE}}
  \item{envir}{evaluation environment option for the '\dots' data arguments. This
	  should only be needed for certain advanced programming applications.}
  \item{ld, hd}{either values in [0, 1] representing the darkest and lightest shades
  of gray or two colors.  The two extremes represent the lowest and highest
  densities seen within each bar of data.}
%%     ~~Describe \code{x} here~~
}

\details{
	describe \code{gfreq} and \code{cfreq} here.

	describe scattered bars
%%  ~~ If necessary, more details than the description above ~~
}


\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{scattebar}{plots scattered bars.}
  \item{gfreq}{a function that accepts a numeric vector and returns a same length
	  vector of character string gray scale colors in "#rrggbb" format.}
  \item{cfreq}{a function that accepts a numeric vector and returns a same length
	  vector of character string colors in "#rrggbb" format.}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
%%\references{
%% ~put references to the literature/web site here ~
%%}
\author{
	Paul Thomas Britton <paul.t.britton@nasa.gov>
%%  ~~who you are~~
}
\note{
	The importance of understanding uncertainty in risk based decision making is
	paramount.  Scattered bar plots were created from a necessaity to visualize
	side by side comparisons of the uncertainty results of simulating the
	outcomes of multiple different events.
	%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~
\section{Warning}{While accurate, in a relative sense, the ancillary function factories
	\code{gfreq} and \code{cfreq} are only intended to produce functions that
	assign shades of color that broadly depict peaks and valleys within each
	bar of data.  For precise depictions and comparisons of absolute density,
	other types of plots should be used (e.g. line graphs of suitably fitted
	density functions).
}

\seealso{
\code{\link{whisker}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(1000, 0, 0.33)
y <- runif(2000, 0, 1)
z <- runif(5000, 0.5, 1)
scatterbar(x, y, z, col = cfreq("gray", "blue"))
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
