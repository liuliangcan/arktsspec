// Expected runtime:
// 1
// a
function pick(flag: boolean): Any {
  if (flag) {
    return 1
  }
  return "a"
}

console.info(`${pick(true)}`)
console.info(`${pick(false)}`)
