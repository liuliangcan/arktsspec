// Expected runtime:
// true
// true
enum EqualityEnum {
  A,
  B
}

console.info(`${EqualityEnum.A == EqualityEnum.A}`)
console.info(`${EqualityEnum.A != EqualityEnum.B}`)
