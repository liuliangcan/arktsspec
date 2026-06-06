// Expected runtime:
// (1,2)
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
let p = new Point(1, 2)
let s: string = "" + p
console.info(s)
