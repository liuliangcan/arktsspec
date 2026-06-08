enum StringAssignEnum: string {
  A = 'a',
  B = 'b'
}

function main(): void {
  let value: string = StringAssignEnum.A
  arktest.assertTrue(value == 'a')
}