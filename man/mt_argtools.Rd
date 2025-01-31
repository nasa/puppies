\name{argtools}
\alias{argtools}
\alias{capture_expression}
\alias{complete_names}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Process Function Arguments
}
%%  ~~function to do ... ~~
\description{
	Place explaination from code comments here.

	The metatools package is collection of metaprogramming functions and
	some error handling functions.
}
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
\usage{
capture_expression(...)
complete_names(lst, envir)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{...}{an argument list}
  \item{lst}{a list of argument list expressions}
  \item{envir}{an environment, where the expressions from \code{lst} are to be
  	evaluated.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	See the source code for psummary and scattebar for specific
	usage examples.
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
    \item{capture_expression}{a is of expression objects.}
    \item{complete_names}{a named list of evaluated objects.}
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
\link{metatools}, \code{\link{warn}}, \code{\link{filter}}, \code{\link{wild2rx}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
f <- function(text, ...) paste(text, puppies:::capture_expression(...))
x <- 1
f("capture this:", x + 1)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{internal}
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
