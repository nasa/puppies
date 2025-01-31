
test_that("default per gives correct notation and digits", {
	expect_match(per(0.5, 2), "50%", fixed = TRUE)
	expect_match(per(0.45), "50%", fixed = TRUE)
	expect_match(per(0.44), "40%", fixed = TRUE)
	expect_match(per(0.43, 2), "43%", fixed = TRUE)
	expect_match(per(0.42, 3), "42.0%", fixed = TRUE)
	expect_match(per(0.405, 1), "40%", fixed = TRUE)
	expect_match(per(0.405, 2), "41%", fixed = TRUE)
	expect_match(per(0.405, 3), "40.5%", fixed = TRUE)
	expect_match(per(50.405, 6), "5,040.50%", fixed = TRUE)
	expect_match(per(0.50001, 4), "50.00%", fixed = TRUE)
	expect_match(per(0.50001, 5), "50.001%", fixed = TRUE)
	expect_match(per(0.50001, 6), "50.0010%", fixed = TRUE)
	expect_match(per(0.4001, 4), "40.01%", fixed = TRUE)
	expect_match(per(0.4001, 5), "40.010%", fixed = TRUE)
	expect_match(per(0.4001, 6), "40.0100%", fixed = TRUE)
	expect_match(per(0.66667), "70%", fixed = TRUE)
	expect_match(per(0.66667, 2), "67%", fixed = TRUE)
	expect_match(per(0.00005, r = signifC),
		"0.005%", fixed = TRUE)
	expect_match(per(0.00005, 2, r = signifC),
		"0.0050%", fixed = TRUE)
	expect_match(per(0.00005, 3, r = signifC),
		"0.00500%", fixed = TRUE)
	expect_match(per(0.00005, 4, r = signifC),
		"0.005000%", fixed = TRUE)
	expect_match(per(0.0000555, 2, r = signifC),
		"0.0056%", fixed = TRUE)
	expect_match(per(0.0000455, 2, r = signifC),
		"0.0046%", fixed = TRUE)
	expect_match(per(0.0000455, 1, r = signifC),
		"0.005%", fixed = TRUE)
	expect_match(per(0.0000555, 2, r = signif),
		"0.0056%", fixed = TRUE)
	expect_match(per(0.0040055, 1, r = signif),
		"0.4%", fixed = TRUE)
	expect_match(per(0.0040055, 2, r = signif),
		"0.40%", fixed = TRUE)
	expect_match(per(0.0040055, 3, r = signif),
		"0.401%", fixed = TRUE)
	expect_match(per(0.0040045, 4, r = signif),
		"0.4005%", fixed = TRUE)
})

