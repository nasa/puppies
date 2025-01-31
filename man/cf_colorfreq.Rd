\name{colorfreq}
\alias{grayfreq}
\alias{hsvfreq}
\alias{rgbfreq}
\alias{colorfreq}
%%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Assign Colors as a Function of Frequency
%%  ~~function to do ... ~~
}
\description{
	The frequency of a value from a sample set can be represented with color.
	By choosing two colors, one for the lowest frequency and one for the highest
	frequency, \code{colorfreq} will linearly interpolate the colors for the
	frequencies that are in between.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
grayfreq(x, g1, g2)
hsvfreq(x, hsv1, hsv2)
rgbfreq(x, rgb1, rgb2)
colorfreq(x, col1, col2)
}

%%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a vector of numeric values.}
  \item{g1, g2}{two values in the closed interval [0, 1] that represent
  	gray value interpolation end points. \code{"black"} is represented by
	\code{0} and \code{"white"} is represented by \code{1}.}
  \item{hsv1, hsv2}{two vectors of three values in the
	  range [0, 1] that represent hue, saturation and value}
  \item{rgb1, rgb2}{two vectors of three values from \code{0:255} that represent
	  red, green and blue.}
  \item{col1, col2}{two character strings in either name representation
	  (like \code{"black"} or \code{"blue"}) or hexidecimal representation
	  \code{"#rrggbb"}.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	The values in the input data x are first mapped to normalized frequency
	values (nfv) so that the maximum frequency = 1, then the nfv are mapped
	to linearly interpolated color values between the first and second
	color parameters.
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{grayfreq}{a vector of character strings in \code{"#rrggbb"} format.}
  \item{hsvfreq}{a vector of character strings in \code{"#rrggbb"} format.}
  \item{rgbfreq}{a vector of character strings in \code{"#rrggbb"} format.}
  \item{colorfreq}{a vector of character strings in \code{"#rrggbb"} format.}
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
\code{\link{shade}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
puppies:::grayfreq(runif(100), 0.7, 0)
puppies:::colorfreq(runif(100), "gray", "blue")
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{internal}
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
