let indexEvaluated_rt_013: boolean = false

function failArray_rt_013(): number[] {
  throw new Error("array failed")
}

function index_rt_013(): int {
  indexEvaluated_rt_013 = true
  return 0
}

try {
  let value_rt_013 = failArray_rt_013()[index_rt_013()]
} catch (e) {
  if (!indexEvaluated_rt_013) {
    console.info("caught index abrupt completion")
  }
}
