\name{psummary}
\alias{psummary}
\alias{psummary.numeric}
\alias{psummary.character}
\alias{psummary.default}
\alias{new_psummary}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Summarize Numeric Vectors and Make Custom Summary Functions
%%  ~~function to do ... ~~
}
\description{
	A generic function \code{psummary} (\bold{P}rogrammable \bold{SUMMARY}) is
	defined to improve custumization and automation of summary statistic
	calculations. \code{new_psummary} is a function factory that creates convenient
       	wrapper functions for custom calls to the generic function \code{psummary}.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
psummary(x, ..., s, o)
\method{psummary}{numeric}(x, ..., s, o, envir = parent.frame(1))
\method{psummary}{character}(x, ..., s, o, envir = parent.frame(1), wild = TRUE,
	is.what = is.numeric)
\method{psummary}{default}(x, ..., s, o)
new_psummary(s)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a list of numeric vectors (default method), a single numeric vector
	 (numeric method) or a character string (character method).}
  \item{\dots}{additional numeric vectors for the numeric method}
  \item{s}{a vector of character string names of summary statistic functions.}
  \item{o}{orientation of the output matrix. i.e. summarize by rows (\code{o = 1}) or
	  by columns (\code{o = 2}).}
  \item{envir}{the evaluation environment of the data arguments.  Used only in
	  advanced programming applications.}
  \item{wild}{a logical value.  \code{FALSE} indicates that \code{x} is a
	  regular expression.  \code{TRUE} indicates that \code{x} is a simplified
	  wildcard pattern.}
  \item{is.what}{a class test function that returns a logical.}
%%     ~~Describe \code{\dots} here~~
}
%%\details{
%%  ~~ If necessary, more details than the description above ~~
%%}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{psummary}{a numeric matrix.}
  \item{psummary.numeric}{a numeric matrix.}
  \item{psummary.character}{a numeric matrix.}
  \item{psummary.default}{a numeric matrix.}
  \item{new_psummary}{a custom psummary function that returns a numeric matrix.}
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
\code{\link{pstats}}, \code{\link{fournum}}, \code{\link{twonum}}, \code{\link{wild2rx}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(100, 0, 0.33)
y <- runif(200, 0, 1)
z <- runif(500, 0.5, 1)
twonum(z, y, x)
fournum(x, y, z)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
