
test_that("sci custom t arg gives correct notation and digits", {
	expect_match(sci(0.0012345, 4, "E"),
		"1.235E-03", fixed = TRUE)
	expect_match(sci(1234.567, 4, "E"),
		"1.235E+03", fixed = TRUE)
})

test_that("default sci gives correct notation and digits", {
	expect_match(sci(0.0012345, 4), "1.235e-03", fixed = TRUE)
	expect_match(sci(0.0012345, 5), "1.2345e-03", fixed = TRUE)
	expect_match(sci(0.0012345, 6), "1.23450e-03", fixed = TRUE)
	expect_match(sci(0.0012345, 3), "1.23e-03", fixed = TRUE)
	expect_match(sci(0.0000345, 4), "3.450e-05", fixed = TRUE)
	expect_match(sci(0.0000345, 5), "3.4500e-05", fixed = TRUE)
	expect_match(sci(1234.567, 4), "1.235e+03", fixed = TRUE)
})

