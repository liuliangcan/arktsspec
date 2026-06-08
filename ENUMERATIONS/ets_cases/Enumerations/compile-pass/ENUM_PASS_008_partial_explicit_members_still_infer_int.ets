enum PartialIntEnum {
  A = 5,
  B,
  C = 9
}

function main(): void {
  arktest.assertTrue((PartialIntEnum.A as int) == 5 && (PartialIntEnum.B as int) == 6 && (PartialIntEnum.C as int) == 9)
}