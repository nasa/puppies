\name{filter}
\alias{filter}
\alias{bfilter}
\alias{nfilter}
\alias{ofilter}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Filter by Object Class and Name
}
%%  ~~function to do ... ~~
\description{
	Place code comment descriptions here.

	The metatools package is collection of metaprogramming functions and
	some error handling functions.
}
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
\usage{
bfilter(is.what, x, envir = parent.frame(1))
nfilter(is.what, pattern, envir = parent.frame(1))
ofilter(is.what, pattern, envir = parent.frame(1))
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{is.what}{a function that accepts an object and returns \code{TRUE}
	  or \code{FALSE} based on if \code{class(object) = "what"}.}
  \item{x}{an object.}
  \item{pattern}{a character string in regular expression format or simplified
	  wildcard format in the case of \code{wild2rx}.}
  \item{envir}{an environment.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	See the source code for other PUPPIES packages for specific usage examples.
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{bfilter}{returns \code{TRUE} or \code{FALSE} if the input object matches
	the input class}
\item{nfilter}{returns a list of names of the objects that match the
	input class and pattern}
\item{ofilter}{returns a list of objects that match the input class and pattern}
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
\link{metatools}, \code{\link{argtools}}, \code{\link{warn}}, \code{\link{wild2rx}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
wild2rx("*ab??cde")
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{internal}
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
