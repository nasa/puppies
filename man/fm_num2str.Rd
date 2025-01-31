\name{num2str}
\alias{num2str}
\alias{dec}
\alias{per}
\alias{sci}
\alias{dol}
\alias{cent}
\alias{deg}
\alias{onein}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Round and Format Numbers
%%  ~~function to do ... ~~
}
\description{
	The \code{num2str} collection of functions performs both significant
	digit rounding and convertion of numbers into character string number
	formats. The \code{num2str} collection of functions are no-frills and
	\strong{WYSIWYG} (\strong{W}hat-\strong{Y}ou-\strong{S}ee-\strong{I}s-\strong{W}hat-\strong{Y}ou-\strong{G}et) by design.  They are functionals and wrapper functions
	for seamlessly applying various rounding methods and formating.
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
sci(x, d = 1, t = "e", r = signifC)
dec(x, d = 1, r = signifC, m = c(".", ","))
per(x, d = 1, t = "\%", r = signifC, m = c(".", ","))
dol(x, d = 1, t = "$", r = signifC, m = c(".", ","))
cent(x, d = 1, t = "\\uffe0", r = signifC, m = c(".", ","))
deg(x, d = 1, t = "\\u00b0", r = signifC, m = c(".", ","))
onein(x, d = 1, t = "1 / ", r = signifC, m = c(".", ","), xr = roundC)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a single numerical value.}
  \item{d}{number of significant digits.}
  \item{t}{a user defined character string that is part of the specified format.}
  \item{r}{a significant digit rounding function.}
  \item{m}{vector of two character strings that represent marks for decimal notation.}
  \item{xr}{an extra rounding function to eliminate possible digits to the right of
	  the decimal place of the denominator (sometimes needed after taking
	  the inverse and after the initial round).}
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
\item{sci}{a scientific notation formated character string representation of the
	input value \code{x}.}
\item{dec}{a decimal formated character string representation of the input value
	\code{x}.}
\item{per}{a percent formated character string representation of the input value
	\code{x}.}
\item{dol}{a dollar formated character string representation of the input value
	\code{x}.}
\item{cent}{a cents formated character string representation of the input value
	\code{x}.}
\item{deg}{a degrees formated character string representation of the input value
	\code{x}.}
\item{onein}{a \code{'1 in #'} formated character string representation of the
	input value \code{x}.}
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
\section{Warning}{
	If \code{onein} encounters an input value that cannot be expressed properly
       	in the \code{'1 in #'} format, it will instead produce decimal formated strings
	but only for the affected values.
}

\seealso{
	\code{\link{formmat}}, \code{\link{roundC}}, \code{\link{signifC}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
dec(0.12345, 3)
dol(55, 2)
x <- 55
dol(x, 2, "x=")
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
