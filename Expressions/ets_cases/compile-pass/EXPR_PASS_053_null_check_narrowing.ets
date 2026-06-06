function maybeString(): string | null {
  return "abc"
}
function main(): void {
  let v: string | null = maybeString()
  if (v !== null) {
    arktest.assertTrue(v.length >= 0)
  } else {
    arktest.assertTrue(v == null)
  }
}
