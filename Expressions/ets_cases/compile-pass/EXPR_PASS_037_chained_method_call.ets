class Builder_37 {
  private value: string = ""
  add(s: string): Builder_37 {
    this.value += s
    return this
  }
  build(): string {
    return this.value
  }
}
function main(): void {
  let result = new Builder_37().add("a").add("b").build()
  arktest.assertTrue(result == "ab")
}
