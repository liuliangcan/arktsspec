class Counter_144 {
  static value: number = 0
}

function main(): void {
  let result = Counter_144.value = 9
  arktest.assertTrue(result == 9)
  arktest.assertTrue(Counter_144.value == 9)
}
