
test_that("dec work", {
	expect_match(dec(50.005, 3),
		"50.0", fixed = TRUE)
	expect_match(dec(50.005, 4),
		"50.01", fixed = TRUE)
	expect_match(dec(50.005, 5),
		"50.005", fixed = TRUE)
	expect_match(dec(50.005, 6),
		"50.0050", fixed = TRUE)
	expect_match(dec(0.005, 3),
		"0.00500", fixed = TRUE)
})



test_that("default dec gives correct notation and digits", {
	expect_match(dec(1.2345e+3, 4), "1,235", fixed = TRUE)
	expect_match(dec(1.2345e+3, 5), "1,234.5", fixed = TRUE)
	expect_match(dec(1.2345e+3, 6), "1,234.50", fixed = TRUE)
	expect_match(dec(12345, 3), "12,300", fixed = TRUE)
	expect_match(dec(12345, 4), "12,350", fixed = TRUE)
	expect_match(dec(12345, 5), "12,345", fixed = TRUE)
	expect_match(dec(12345, 6), "12,345.0", fixed = TRUE)
	expect_match(dec(12345, 7), "12,345.00", fixed = TRUE)
	expect_match(dec(12300012345.678, 14), "12,300,012,345.678", fixed = TRUE)
	expect_match(dec(0.01555, 2, r = signifC),
		"0.016", fixed = TRUE)
	expect_match(dec(0.01555, 3, r = signifC),
		"0.0156", fixed = TRUE)
	expect_match(dec(0.01555, 4, r = signifC),
		"0.01555", fixed = TRUE)
	expect_match(dec(0.01555, 5, r = signifC),
		"0.01555", fixed = TRUE)
	expect_match(dec(0.01555, 2, r = signif),
		"0.016", fixed = TRUE)
	expect_match(dec(1.5, 1, r = signifC),
		"2", fixed = TRUE)
	expect_match(dec(1.5, 1, r = signif),
		"2", fixed = TRUE)
	expect_match(dec(2.5, 1, r = signifC),
		"3", fixed = TRUE)
	expect_match(dec(2.5, 1, r = signif),
		"2", fixed = TRUE)
})

test_that("dec custom m arg gives correct notation and digits", {
	expect_match(dec(1.2345e+3, 4, m = c(",", "")),
		"1235", fixed = TRUE)
	expect_match(dec(1.2345e+3, 5, m = c(",", "")),
		"1234,5", fixed = TRUE)
	expect_match(dec(1.2345e+3, 6, m = c(",", "")),
		"1234,50", fixed = TRUE)
	expect_match(dec(1.2345e+3, 7, m = c(",", "")),
		"1234,500", fixed = TRUE)
})

