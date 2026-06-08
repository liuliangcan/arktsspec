enum StringUnionEnum: string {
  A = 'a',
  B = 'b'
}

function main(): void {
  let value: string | int = StringUnionEnum.A
  arktest.assertTrue(value == 'a')
}