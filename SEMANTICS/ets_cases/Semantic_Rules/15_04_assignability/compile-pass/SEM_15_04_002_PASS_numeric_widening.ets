/*
 * @id SEM_15_04_002_PASS_numeric_widening
 * @expect compile-pass
 * @section 15.4
 * @design 合法数值拓宽赋值。
 * @note Generated one-to-one from test_design. Replace scaffold body with rule-specific code when promoting to conformance suite.
 */

function sem_15_04_pass_002_numeric_widening(): void {
  let value: int = 1
  value = value + 1
}

