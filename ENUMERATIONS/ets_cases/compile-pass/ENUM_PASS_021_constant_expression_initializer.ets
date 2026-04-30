enum ConstExprEnum {
  A = 1 + 2,
  B = 1 << 3
}

function main(): void {
  arktest.assertTrue((ConstExprEnum.A as int) == 3 && (ConstExprEnum.B as int) == 8)
}