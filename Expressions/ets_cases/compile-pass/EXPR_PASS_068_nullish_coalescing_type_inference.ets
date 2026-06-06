function main(): void {
  let a: string | null = null
  let result = a ?? "default"
  arktest.assertTrue(result == "default")
  let b: number | undefined = undefined
  let result2 = b ?? 0
  arktest.assertTrue(result2 == 0)
}
