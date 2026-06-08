class Service_64 {
  getValue(): string | undefined {
    return "value"
  }
}
function main(): void {
  let s: Service_64 | null = new Service_64()
  let v = s!.getValue()!
  arktest.assertTrue(v == "value")
}
