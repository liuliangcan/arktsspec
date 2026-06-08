enum StringRelationalEnum: string {
  A = 'aa',
  B = 'bb'
}

function main(): void {
  let result: boolean = StringRelationalEnum.A < StringRelationalEnum.B
  arktest.assertTrue(result)
}