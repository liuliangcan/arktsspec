enum ByteBaseEnum: byte {
  A = 0,
  B = 1
}

function main(): void {
  let raw: byte = ByteBaseEnum.B
  arktest.assertTrue(raw == 1)
}