interface IPoint_22 {
  x: number
  y: number
  optional?: string
}
function main(): void {
  let p1: IPoint_22 = { x: 1, y: 2 }
  arktest.assertTrue(p1.x == 1 && p1.y == 2)
  let p2: IPoint_22 = { x: 1, y: 2, optional: "test" }
  arktest.assertTrue(p2.optional == "test")
}
