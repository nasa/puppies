test_that("default dol gives correct notation and digits", {
	expect_match(dol(1.2345e+3, 4), "$1,235", fixed = TRUE)
	expect_match(dol(1.2345e+3, 5), "$1,234.5", fixed = TRUE)
	expect_match(dol(42, 2, t = "answer="), "answer=42", fixed = TRUE)
})

test_that("default cent gives correct notation and digits", {
	expect_match(cent(1.2345e+3, 4),
		"1,235\uffe0", fixed = TRUE)
	expect_match(cent(1.2345e+3, 5),
		"1,234.5\uffe0", fixed = TRUE)
})

test_that("default deg gives correct notation and digits", {
	expect_match(deg(1.2345e+3, 4),
		"1,235\u00b0", fixed = TRUE)
	expect_match(deg(1.2345e+3, 5),
		"1,234.5\u00b0", fixed = TRUE)
})
