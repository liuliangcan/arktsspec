// Expected: compile pass with warning
enum LeftEnum {
  A,
  B
}

enum RightEnum {
  C,
  D
}

let same: boolean = LeftEnum.A == RightEnum.C
console.info(`${same}`)

