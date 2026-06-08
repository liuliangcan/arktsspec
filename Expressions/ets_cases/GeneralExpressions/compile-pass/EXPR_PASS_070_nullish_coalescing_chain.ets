function main(): void {
  let a: string | null | undefined = null
  let result = a ?? null ?? "default"
  arktest.assertTrue(result == "default")
}
