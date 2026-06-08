class Builder_153 {
  value(): number {
    return 5
  }
}

function main(): void {
  let result = (new Builder_153()).value()
  arktest.assertTrue(result == 5)
}
