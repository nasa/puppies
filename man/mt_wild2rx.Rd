\name{wild2rx}
\alias{wild2rx}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
	Generate Regular Expressions
}
%%  ~~function to do ... ~~
\description{
	Convert simplified wildcard patterns into regex expressions.
}
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
\usage{
wild2rx(pattern, trim.head = TRUE, trim.tail = TRUE)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{pattern}{a character string in regular expression format or simplified
	  wildcard format in the case of \code{wild2rx}.}
  \item{trim.head}{a logical value.  \code{TRUE} forces the pattern to be
  	matched at the beginning of each line.}
  \item{trim.tail}{a logical value.  \code{TRUE} forces the pattern to be
  	matched at the end of each line.}
%%     ~~Describe \code{\dots} here~~
}
\details{
	pattern:
        * - matches zero or more characters
        ? - matches a single character

	describe the conversion details here and the meaning of the
	characters	
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
\item{wild2rx}{returns a character string in regular expression format.}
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

%%\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
%%}
\examples{
utils::glob2rx("*ab??cde")
wild2rx("*ab??cde")
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
%%\keyword{ ~kwd1 }
%%\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
