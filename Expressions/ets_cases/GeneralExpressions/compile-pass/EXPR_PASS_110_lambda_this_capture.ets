class Counter_110 {
  private count: number = 0
  increment(): void {
    let f = () => {
      this.count++
    }
    f()
  }
  getCount(): number {
    return this.count
  }
}
function main(): void {
  let c = new Counter_110()
  c.increment()
  arktest.assertTrue(c.getCount() == 1)
}
