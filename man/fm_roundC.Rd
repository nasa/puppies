\name{roundC}
\alias{roundU}
\alias{roundD}
\alias{roundC}
\alias{signifU}
\alias{signifD}
\alias{signifC}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Round Numbers (Half Round Up)
%%  ~~function to do ... ~~
}
\description{
	In the world outside of microprocessor standards, one may encounter
	many reasons to employ the common half round up method (opposed to
	rounding towards the nearest even number as in the IEC 60559 standard).
	\code{roundC} and \code{signifC} are alternatives to the similar but
	different \code{base::round} and \code{base::signif} functions, which
	use the IEC 60559 standard. The functions, herein, perform the common
	rounding (half round up) method, as well as the round up and round down
	methods.  Within reasonable limitations of floating point arithmetic, they
	will produce consistent rounding behavior. They can round to a specified
	precision about the decimal point or round to a specified number of
	significant digits.
       	%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
roundU(x, d = 0)
roundD(x, d = 0)
roundC(x, d = 0)
signifU(x, d = 1)
signifD(x, d = 1)
signifC(x, d = 1)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{a numerical value.}
  \item{d}{number of significant digits or precision digits.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	In the relm of physical measurements and scientific notation, numbers have two
	attributes: length and scale.  length is the total number of digits (significant
	digits) and scale is the number of digits to the right of the decimal point
	(precision digits).

	In the \code{roundC} group of functions (vs \code{signifC}), the argument
	\code{d} represents precision digits.  And they are the number of decimal places
	from decimal point, where rounding should begin to occur.  Since the concept of
	precision in numbers is relative to the unit of measure, negative precision
	translates to lack of significance to the left of the decimal point.  Specifically,
	a negative \code{d} sent to \code{roundC} indicates rounding beginning
	\code{abs(d)} places to the left of the decimal point and a non-negative \code{d}
	indicates rounding beginning \code{d} places to the right of the decimal point.
	See the example section below.
%%  ~~ If necessary, more details than the description above ~~
}

\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{roundU}{a number rounded up to the specified precision}
\item{roundD}{a number rounded down to the specified precision}
\item{roundC}{a number common rounded using the common half round up. (i.e. up if the
	next digit to the right is 5 or greater and down otherwise.)}
\item{signifU}{a number rounded up to the specified significance}
\item{signifD}{a number rounded down to the specified significance}
\item{signifC}{a number common rounded to the specified significance}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
%%\references{
%%	add references to the rounding methods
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
	Floating point arithmetic has practical limititions. If the number of
	significant digits or the number of precision digits specified approaches
	the system limits (usually not until around 15 digits), then the output of
	these functions may not be consistent. However, the purpose of these functions
	isn't to display calculation results with arbitrary precision. The intent is to
	have definitive control over how values are displayed within summaries and plots.
}


\seealso{
	\code{\link{formmat}}, \code{\link{num2str}}
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
round(2.5)
roundC(2.5)

roundC(1234.56, -1)
signifC(1234.56, 3)
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
