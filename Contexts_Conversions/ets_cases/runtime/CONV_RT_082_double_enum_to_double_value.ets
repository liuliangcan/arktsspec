// Expected runtime:
// 1
enum DoubleEnum: double { A = 1.0, B = 2.0, C = 3.141592653589 }
let d: double = DoubleEnum.A
console.info(`${d}`)
