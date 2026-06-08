enum StringInitEnum {
  A = 'a',
  B = 'b'
}

function main(): void {
  arktest.assertTrue(StringInitEnum.A == 'a' && StringInitEnum.B == 'b')
}