\name{shade}
\alias{shade}
%%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Assign a Shade Value as a Function of Frequency
%%  ~~function to do ... ~~
}
\description{
	The frequency of a value from a sample set can be represented with color.
	As a precurser to assigning a color, we must first be able to assign a
	value between a specified range.  Given two end point values that
	represent the highest and lowest frequency values, \code{shade}
	will linearly interpolate output values for the frequencies that
	are in between.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
shade(x, s1, s2)
}

%%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a vector of numeric values.}
  \item{s1, s2}{interpolation end point values}
%%     ~~Describe \code{\dots} here~~
}
\details{
	The values in the input data x are first mapped to normalized frequency
	values (nfv) so that the maximum frequency = 1, then the nfv are mapped
	to linearly interpolated values between \code{s1} and \code{s2}.
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{shade}{a vector of values between \code{s1} and \code{s2}.}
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
\code{\link{colorfreq}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
puppies:::shade(runif(20), 0, 1)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{internal}
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
