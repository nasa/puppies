\name{pstats}
\alias{pstats}
\alias{fif}
\alias{nfi}
\alias{ef}
\alias{mc}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Characterize Uncertainty
%%  ~~function to do ... ~~
}
\description{
	Quantiles can be used to characterize the uncertainty of a distribution. The
	fifth percentile (\code{fif}) and ninety fifth percentile (\code{nfi})
	demarcate (in a practical sense) the left and right distribution tails.
	The error factor (\code{ef}) measures the right tail as a factor of the median.
	And the mean confidence or the quantile associated with the mean (\code{mc})
	shows what percentage of values lie below the mean.  Collectively, the
	\code{pstats} (\bold{P}robability \bold{STAT}istics) functions form an
	insightful characterization of uncertainty.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
fif(x)
nfi(x)
ef(x)
mc(x)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{A numeric vector.}
%%     ~~Describe \code{\dots} here~~
}
%%\details{
%%  ~~ If necessary, more details than the description above ~~
%%}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{fif}{a single numeric value: the fifth percentile}
  \item{nfi}{a single numeric value: the ninety fifth percentile}
  \item{ef}{a single numeric value: the error factor or \code{nfi / mean}}
  \item{mc}{a single numeric value: the mean confidence or percentile of the mean}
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
\code{\link{psummary}}, \code{\link{fournum}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- runif(100)
fif(x)
nfi(x)
mc(x)
ef(x)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
