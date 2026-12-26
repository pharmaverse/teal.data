testthat::test_that("default_cdisc_join_keys is assigned in package environment", {
  testthat::expect_true(exists("default_cdisc_join_keys", where = asNamespace("teal.data")))
  testthat::expect_gt(length(default_cdisc_join_keys), 0)
})

testthat::test_that("default_cdisc_join_keys subsetting of datasets with parent is valid", {
  # indirect test to build_cdisc_join_keys
  ds <- c("ADTTE", "ADSL")
  result <- default_cdisc_join_keys[ds]
  testthat::expect_length(result, 2)
  testthat::expect_length(parents(result), 1)
})

testthat::test_that("default_cdisc_join_keys subsetting of dataset without parent contains parent", {
  # indirect test to build_cdisc_join_keys
  ds <- c("ADTTE", "ADEX", "ADRS")
  result <- default_cdisc_join_keys[ds]
  testthat::expect_length(result, 4)
  testthat::expect_length(parents(result), 3)
})

testthat::test_that("default_cdisc_join_keys infers shared primary keys between sibling datasets", {
  jk <- default_cdisc_join_keys["ADLB", "ADRS"]
  testthat::expect_identical(
    jk,
    c(STUDYID = "STUDYID", USUBJID = "USUBJID", PARAMCD = "PARAMCD", AVISIT = "AVISIT")
  )
  merged <- merge(rADLB, rADRS, by.x = names(jk), by.y = unname(jk), all = TRUE)
  testthat::expect_identical(nrow(merged), nrow(rADLB) + nrow(rADRS))
})
