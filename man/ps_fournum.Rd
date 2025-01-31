\name{fournum}
\alias{fournum}
\alias{twonum}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Compute Two and Four Number Summaries
%%  ~~function to do ... ~~
}
\description{
	\code{fournum} produces a four part (\code{fif}, \code{median},
	\code{mean} and \code{nfi}) summary of the inputs. \code{twosum} produces
	a two part (\code{mc} and \code{ef}) summary.  They were created from
	specific calls to the function factory \code{\link{new_psummary}}.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
fournum(..., o = 2, envir = parent.frame(1))
twonum(..., o = 2, envir = parent.frame(1))
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{\dots}{arguments to be passed to the generic \code{psummary} function.}
  \item{o}{orientation of the output matrix. i.e. summarize by rows (o = 1) or
	  by columns (o = 2).}
  \item{envir}{See \code{psummary}. Only needed for advanced
	programming.}
%%     ~~Describe \code{\dots} here~~
}
%%\details{
%%  ~~ If necessary, more details than the description above ~~
%%}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{fournum}{a numeric matrix.}
  \item{twonum}{a numeric matrix.}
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
\code{\link{pstats}}, \code{\link{psummary}}, \code{\link{new_psummary}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(100, 0, 0.33)
y <- runif(200, 0, 1)
z <- runif(500, 0.5, 1)
fournum(x, y, z)
twonum(x, y, z)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
