
test_that("default onein gives correct notation and digits", {
	expect_match(onein(0.5), "1 / 2", fixed = TRUE)
	expect_match(onein(0.45), "1 / 2", fixed = TRUE)
	expect_match(onein(0.44), "1 / 2", fixed = TRUE)
	expect_match(onein(0.43), "1 / 2", fixed = TRUE)
	expect_match(onein(0.42), "1 / 2", fixed = TRUE)
	expect_match(onein(0.41), "1 / 2", fixed = TRUE)
	expect_match(onein(0.405), "1 / 2", fixed = TRUE)
	expect_match(onein(0.401), "1 / 2", fixed = TRUE)
	expect_match(onein(0.4001), "1 / 2", fixed = TRUE)
	expect_match(onein(0.40), "1 / 3", fixed = TRUE)
	expect_match(onein(0.35), "1 / 3", fixed = TRUE)
	expect_match(onein(0.33), "1 / 3", fixed = TRUE)
	expect_match(onein(0.33333), "1 / 3", fixed = TRUE)
	expect_match(onein(0.30), "1 / 3", fixed = TRUE)
	expect_match(onein(0.29), "1 / 3", fixed = TRUE)
	expect_match(onein(0.28), "1 / 4", fixed = TRUE)
	expect_match(onein(0.27), "1 / 4", fixed = TRUE)
	expect_match(onein(0.26), "1 / 4", fixed = TRUE)
	expect_match(onein(0.25), "1 / 4", fixed = TRUE)
	expect_match(onein(0.66667), "1 / 1", fixed = TRUE)
	expect_match(onein(0.00005), "1 / 20,000", fixed = TRUE)
	expect_match(onein(0.0000555, 2),
		"1 / 18,000", fixed = TRUE)
})

test_that("onein custom t arg gives correct notation and digits", {
	expect_match(onein(0.5, t = "1 in "),
		"1 in 2", fixed = TRUE)
	expect_match(onein(0.45, t = "1 in "),
		"1 in 2", fixed = TRUE)
	expect_match(onein(0.33333, t = "1 in "),
		"1 in 3", fixed = TRUE)
	expect_match(onein(0.66667, t = "1 in "),
		"1 in 1", fixed = TRUE)
	expect_match(onein(0.00005, t = "1 in "),
		"1 in 20,000", fixed = TRUE)
	expect_match(onein(0.0000555, 2, t = "1 in "),
		"1 in 18,000", fixed = TRUE)
})
