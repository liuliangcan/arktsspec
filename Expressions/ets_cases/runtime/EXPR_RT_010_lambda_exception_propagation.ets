let f_rt_010 = (): number => {
  throw new Error("lambda error")
}

try {
  let value_rt_010 = f_rt_010()
} catch (e) {
  console.info("caught lambda error")
}
