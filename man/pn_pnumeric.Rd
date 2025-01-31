\name{pnumeric}
\alias{pnumeric}
\alias{is.pnumeric}
\alias{as.pnumeric}
\alias{isnot_probability}
\alias{is_probability}
\alias{all_probability}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{Construct, Coerce and Validate Probabilities}

\description{
	The \code{pnumeric} (\bold{P}robability \bold{NUMERIC}) S3 class construction,
	coercion, and validation methods. Some lower level validation functions
	are also included.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}

\usage{
pnumeric(p = 0, times = 1)
is.pnumeric(x)
as.pnumeric(x)
isnot_probability(x)
is_probability(x)
all_probability(x)
}

%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{p}{a probability.}
  \item{times}{length of the return vector.}
  \item{x}{the value or vector to be tested, coerced or constructed.}
%%     ~~Describe \code{x} here~~
}

%\details{
%%  ~~ If necessary, more details than the description above ~~
%}

\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
  \item{pnumeric}{returns a vector of probabilities with class set to \code{"pnumeric"}.}
  \item{is.pnumeric}{a logical.  TRUE if \code{x} is a \code{pnumeric}.}
  \item{as.pnumeric}{attempts to coerce the input to a \code{pnumeric}.}
  \item{isnot_probability}{a vector of logical values}
  \item{is_probability}{a vector of logical values.  \code{TRUE} for each
  	element of the input vector that is a probability (i.e. contained
	in the closed interval [0, 1].}
  \item{all_probability}{a single logical value.  \code{TRUE} if each element
  	of the input vector is a probability.}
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
\code{\link{plogic}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
x <- pnumeric(0.5, 2)
is.pnumeric(x)
y <- c(0.1, 0.2, 0.3)
is.pnumeric(y)
z <- as.pnumeric(y)
is.pnumeric(z)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
