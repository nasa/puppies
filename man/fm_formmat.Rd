\name{formmat}
\alias{formmat}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Round and Format Numbers and Matrices
%%  ~~function to do ... ~~
}
\description{
	The \code{formmat} function performs both significant digit rounding and
	convertion of matrices of numbers into matrices of character
	string number formats. The \code{formmat} function is both a functional and
	a wrapper function for seamlessly applying rounding and formating across
	vectors and matrices.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
formmat(x, f = sci, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a numeric vector or matrix (\code{formmat})}
  \item{f}{a format function that converts numbers to srings. \code{\link{dec}},
   and \code{\link{sci}} are examples.}
  \item{\dots}{the parameters to be passed to the function \code{f}.
	  See the \code{\link{num2str}} collection of functions.}
%%     ~~Describe \code{\dots} here~~
}
%%\details{
%%	Describe the requirements for writing one's own number2string
%%	function \code{f}.
%%  ~~ If necessary, more details than the description above ~~
%%}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{formmat}{a vector or matrix of formated characters strings representing the numerical values of the input vector or matrix \code{x}.}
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
	The name '\code{formmat}' is a mashup of \bold{FORM}mat and \bold{MAT}rix.
       The \code{formmat}, \code{num2str} and \code{roundC} collections of functions
       were borne out of unexpected results, a desire for easy to remember options,
	and a goal to minimize visits to the help pages of the \code{base} package
	functions: \code{format}, \code{formatC}, \code{sprintf}, \code{round},
	\code{trunc}, \code{option} and \code{signif}. 
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
	\code{\link{num2str}}, \code{\link{roundC}}, \code{\link{signifC}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
formmat(matrix(runif(16), 4, 4), f = onein, d = 2)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
