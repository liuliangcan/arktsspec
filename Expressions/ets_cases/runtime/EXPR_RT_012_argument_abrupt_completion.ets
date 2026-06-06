let evaluated_rt_012: boolean = false

function fail_rt_012(): number {
  throw new Error("left argument failed")
}

function mark_rt_012(): number {
  evaluated_rt_012 = true
  return 1
}

function use_rt_012(a: number, b: number): number {
  return a + b
}

try {
  let value_rt_012 = use_rt_012(fail_rt_012(), mark_rt_012())
} catch (e) {
  if (!evaluated_rt_012) {
    console.info("caught argument abrupt completion")
  }
}
