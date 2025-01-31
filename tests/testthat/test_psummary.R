qscan <- function(...) scan(..., quiet = TRUE)

m_prob <- matrix(qscan("m_prob.txt"), nrow = 100, ncol = 4)
A <- m_prob[, 1]
B <- m_prob[, 2]
C <- m_prob[, 3]
D <- m_prob[, 4]

test_that("psummary twonum", {
	expect_snapshot(eval(call("twonum", list(A))))
	expect_snapshot(psummary(A, s = c("mc", "ef")))
	expect_snapshot(eval(call("twonum", list(A, B))))
	expect_snapshot(psummary(A, B, s = c("mc", "ef")))
	expect_snapshot(eval(call("twonum", list(C, D, A, B))))
	expect_snapshot(psummary(C, D, A, B, s = c("mc", "ef")))
})

test_that("psummary fournum", {
	expect_snapshot(eval(call("fournum", list(A))))
	expect_snapshot(psummary(A, s = c("fif", "median", "mean", "nfi")))
	expect_snapshot(eval(call("fournum", list(A, B))))
	expect_snapshot(psummary(A, B, s = c("fif", "median", "mean", "nfi")))
	expect_snapshot(eval(call("fournum", list(C, D, A, B))))
	expect_snapshot(psummary(C, D, A, B, s = c("fif", "median", "mean", "nfi")))
})
