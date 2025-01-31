#
# mt_wild2rx.R
# Author: Paul Thomas Britton
# mt = metatools
#
# pattern matching functions
###########################

#
# wild2rx() - convert a simplified wildcard or glob style pattern into
# 	a regular expression
#
# todo: need description, examples and limitations
#
# pattern:
#	* - matches zero or more characters
#	? - matches a single character
#
# trim.head = TRUE forces the pattern to match at the beginning of each line
# trim.tail = TRUE forces the pattern to match at the end of each line
#
wild2rx <- function(pattern, trim.head = TRUE, trim.tail = TRUE) {
    p <- gsub("\\.", "\\\\.", paste0("^", pattern, "$"))
    p <- gsub("\\?", ".", gsub("\\*", ".*", p))
    p <- gsub("([^\\])\\{", "\\1\\\\{", p)
    if (trim.tail) p <- sub("\\.\\*\\$$", "", p)
    if (trim.head) p <- sub("\\^\\.\\*", "", p)
    return(p)
}
