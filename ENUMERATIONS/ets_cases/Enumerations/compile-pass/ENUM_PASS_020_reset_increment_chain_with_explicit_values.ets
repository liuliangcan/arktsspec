enum ResetChainEnum {
  A,
  B = 100,
  C,
  D = 7,
  F
}

function main(): void {
  arktest.assertTrue((ResetChainEnum.A as int) == 0 && (ResetChainEnum.C as int) == 101 && (ResetChainEnum.F as int) == 8)
}