// Expected runtime:
// 0
// 100
// 101
// 7
// 8
enum ResetChainValues {
  A,
  B = 100,
  C,
  D = 7,
  F
}

console.info(`${ResetChainValues.A}`)
console.info(`${ResetChainValues.B}`)
console.info(`${ResetChainValues.C}`)
console.info(`${ResetChainValues.D}`)
console.info(`${ResetChainValues.F}`)
