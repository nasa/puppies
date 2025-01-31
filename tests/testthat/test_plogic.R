
set.seed(7)
x_aa <- as.pnumeric(runif(10))
y_aa <- as.pnumeric(runif(10))

test_that("plogic and() methods", {
	expect_equal(0.5 %and% 0.5, as.pnumeric(0.25))
	expect_equal(and(0.5, 0.5), as.pnumeric(0.25))
	expect_equal(0.1 %and% 0.1 %and% 0.1, as.pnumeric(0.001))
	expect_equal(and(0.1, 0.1, 0.1), as.pnumeric(0.001))
	expect_equal(x_aa %and% y_aa, and(x_aa, y_aa))
})

test_that("plogic or() methods", {
	expect_equal(0.5 %or% 0.5, as.pnumeric(0.75))
	expect_equal(or(0.5, 0.5), as.pnumeric(0.75))
	expect_equal(0.5 %or% 0.5 %or% 0.5, as.pnumeric(0.875))
	expect_equal(or(0.5, 0.5, 0.5), as.pnumeric(0.875))
	expect_equal(x_aa %or% y_aa, or(x_aa, y_aa))
})
