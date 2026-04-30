// Expected runtime:
// true
// true
enum RelationalEnum {
  A,
  B,
  C
}

console.info(`${RelationalEnum.A < RelationalEnum.B}`)
console.info(`${RelationalEnum.C >= RelationalEnum.B}`)
