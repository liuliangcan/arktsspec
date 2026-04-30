enum LongBaseEnum: long {
  A = 0,
  B = 1
}

function main(): void {
  let raw: long = LongBaseEnum.B
  arktest.assertTrue(raw == 1)
}