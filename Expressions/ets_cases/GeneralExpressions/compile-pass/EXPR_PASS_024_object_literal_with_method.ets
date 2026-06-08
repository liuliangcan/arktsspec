interface ICalculator_24 {
  value: number
  add(x: number): void
}
function main(): void {
  let calc: ICalculator_24 = {
    value: 0,
    add(x: number): void {
      this.value += x
    }
  }
  calc.add(5)
  arktest.assertTrue(calc.value == 5)
}
