qscan <- function(...) scan(..., quiet = TRUE)

m100m <- matrix(qscan("m100m.txt"), nrow = 10, ncol = 10)
m1m <- matrix(qscan("m1m.txt"), nrow = 10, ncol = 10)
m10k <- matrix(qscan("m10k.txt"), nrow = 10, ncol = 10)
m100 <- matrix(qscan("m100.txt"), nrow = 10, ncol = 10)
m1 <- matrix(qscan("m1.txt"), nrow = 10, ncol = 10)
m001 <- matrix(qscan("m001.txt"), nrow = 10, ncol = 10)
m_prob <- matrix(qscan("m_prob.txt"), nrow = 20, ncol = 20)

test_that("formmat: 10x10 matrix to sci", {
	expect_snapshot(formmat(m100m, sci, 4))
	expect_snapshot(formmat(m1m, sci, 4))
	expect_snapshot(formmat(m10k, sci, 4))
	expect_snapshot(formmat(m100, sci, 4))
	expect_snapshot(formmat(m1, sci, 4))
	expect_snapshot(formmat(m001, sci, 4))
})

test_that("formmat: 10x10 matrix to dec", {
	expect_snapshot(formmat(m100m, dec, 4))
	expect_snapshot(formmat(m1m, dec, 4))
	expect_snapshot(formmat(m10k, dec, 4))
	expect_snapshot(formmat(m100, dec, 4))
	expect_snapshot(formmat(m1, dec, 4))
	expect_snapshot(formmat(m001, dec, 4))
})

test_that("formmat: 10x10 matrix to per", {
	expect_snapshot(formmat(m100m, per, 4))
	expect_snapshot(formmat(m1m, per, 4))
	expect_snapshot(formmat(m10k, per, 4))
	expect_snapshot(formmat(m100, per, 4))
	expect_snapshot(formmat(m1, per, 4))
	expect_snapshot(formmat(m001, per, 4))
})

test_that("formmat: 20x20 prob matrix to onein", {
	expect_snapshot_output(formmat(m_prob, onein, 4))
	expect_snapshot_output(formmat(m_prob, onein, 3))
	expect_snapshot_output(formmat(m_prob, onein, 2))
	expect_snapshot_output(formmat(m_prob, onein, 1))
})
