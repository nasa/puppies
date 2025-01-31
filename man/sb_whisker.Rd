\name{whisker}
\alias{whisker}
\alias{wtext}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{ Add Whiskers and Annotations to Scatterbar Plots}

\description{
	 The \code{whisker} and \code{wtext} functions are wrappers for the
	 \code{segments} and \code{text} functions of the \code{graphics}
	 package.  \code{whisker} and \code{wtext} make it easy to add whiskers
	 and text annotations to \code{scatterbar} plots.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}

\usage{
whisker(at, o = 2, col = "black", l = 0.4, w = 2.5, pos = 1)
wtext(wh, o = 2, pos = 1, offset = 0.05, text, col = "black", cex = 1,
      adj = c(switch(pos, 1, 0), 0.5), srt = switch(o, 45, 0), ...)
}

%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{at}{data value locations on a scattebar plot where whiskers will be drawn.}
  \item{o}{scattered bar orientation. \code{o = 1} produces vertical whiskers on
	  horizontal scattered bars and \code{o = 2} produces horizontal whiskers
	  on vertical scattered bars.}
  \item{col}{whisker or text color. can be a matrix of colors.}
  \item{l}{length of whisker segments}
  \item{w}{width of whisker segments}
  \item{pos}{\code{pos = 1} represents the left or bottom positions (based on \code{o}.
	  and \code{pos = 2} represents the right or top positions.}
  \item{wh}{segment coordinates that characterize the location each whiskers.}
  \item{offset}{fraction of l offset of text to whisker end point}
  \item{text}{text annotation corresponding to the whisker}
  \item{cex}{character expansion factor}
  \item{adj}{adjustment vector}
  \item{srt}{string rotation angle in degrees}
  \item{\dots}{additional arguments to be passed to \code{text}}
%%     ~~Describe \code{x} here~~
}

%%\details{
%%  ~~ If necessary, more details than the description above ~~
%%}

\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{whisker}{add whiskers to the current plot and return whisker coordinates.}
  \item{wtext}{add text annotations at whisker coordinates.}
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
%%\note{
%%  ~~further notes~~
%%}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
\code{\link{scatterbar}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(1000, 0, 0.33)
y <- runif(2000, 0, 1)
z <- runif(5000, 0.5, 1)
scatterbar(x, y, z, col = cfreq("gray", "blue"))
m <- psummary(x, y, z, s = c("mean", "mc"))
w <- whisker(m[1, ])
wtext(w, text = formmat(m[2, ], f = per, d = 2))
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
