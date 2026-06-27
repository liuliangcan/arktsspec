function main(): void {
  // @expect-error ESE0318: Type 'Double' cannot be assigned to type 'Float'
  let f: float = 1.0
  arktest.assertTrue(f == 1.0f)
}
