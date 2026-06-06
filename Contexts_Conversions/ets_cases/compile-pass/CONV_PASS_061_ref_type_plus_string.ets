class Point {
  x: int = 0
  y: int = 0
  toString(): string {
    return "(" + this.x + "," + this.y + ")"
  }
  constructor(px: int, py: int) {
    this.x = px
    this.y = py
  }
}

function main(): void {
  let p = new Point(1, 2)
  let s: string = "" + p
  arktest.assertTrue(s == "(1,2)")
}
