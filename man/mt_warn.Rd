\name{warn}
\alias{warn}
\alias{warnif}
\alias{warnifnot}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Error Handling
}
%%  ~~function to do ... ~~
\description{
	Needs description.

	The metatools package is collection of metaprogramming functions and
	some error handling functions.
}
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
\usage{
warnif(e, kind)
warnifnot(e, kind)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{e}{an expression that evaluates to a logical}
  \item{kind}{a character string representing a kind of error. Can be either
	  \code{"type"}, \code{"range"}, \code{"missing"}, \code{"search"},
	  \code{"conversion"}, or \code{"size"}.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	See the source code for other PUPPIES packages for specific usage examples.
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{warnif}{returns \code{TRUE} or \code{FALSE} and prints a warning message.}
\item{warnifnot}{returns \code{TRUE} or \code{FALSE} and prints a warning message.}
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
\link{metatools}, \code{\link{argtools}}, \code{\link{filter}}, \code{\link{wild2rx}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
wild2rx("*ab??cde")
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{internal}
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
