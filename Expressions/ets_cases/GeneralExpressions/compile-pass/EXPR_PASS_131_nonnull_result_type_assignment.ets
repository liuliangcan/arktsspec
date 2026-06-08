function main(): void {
  let maybe: string | undefined = "ready"
  let sure: string = maybe!
  arktest.assertTrue(sure == "ready")
}
