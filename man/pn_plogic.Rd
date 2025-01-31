\name{plogic}
\alias{plogic}
\alias{not}
\alias{!.pnumeric}
\alias{mn}
\alias{\%and\%}
\alias{&.pnumeric}
\alias{and}
\alias{and.numeric}
\alias{and.character}
\alias{and.default}
\alias{\%or\%}
\alias{|.pnumeric}
\alias{or}
\alias{or.numeric}
\alias{or.character}
\alias{or.default}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Logic Gate Operations for Probabilities
%%  ~~function to do ... ~~
}
\description{
	Propagate the uncertainty of probability distributions through
	logic gates by performing logic gate operations on vectors of sample
	values.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
not(x)
\method{!}{pnumeric}(x)
mn(x, m, n)
x \%and\% y
\method{&}{pnumeric}(x, y)
and(x, ...)
\method{and}{numeric}(x, ...)
\method{and}{character}(x, ..., wild = TRUE, is.what = is.pnumeric, envir = parent.frame(1))
\method{and}{default}(x, ...)
x \%or\% y
\method{|}{pnumeric}(x, y)
or(x, ...)
\method{or}{numeric}(x, ...)
\method{or}{character}(x, ..., wild = TRUE, is.what = is.pnumeric, envir = parent.frame(1))
\method{or}{default}(x, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x, y}{numeric values or vectors. For the \code{character} methods, \code{x}
  	is a character string pattern.}
  \item{...}{numeric values or vectors}
  \item{m, n}{whole numbers where \code{0 <= m =< n}}
  \item{is.what}{a test function returning a logical}
  \item{wild, envir}{a logical indicating the
  	type of pattern and the environment to look for pattern matches.}
}
%%\details{
%%  ~~ If necessary, more details than the description above ~~
%%}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{all}{a pnumeric values or vector.}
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
	The name '\code{plogic}' comes from \bold{P}robability \bold{LOGIC}.
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
\code{\link{pnumeric}}, \code{\link{wild2rx}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(10)
y <- runif(10)
not(x)
mn(x, 1, 2)
and(x, y)
or(x, y)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
