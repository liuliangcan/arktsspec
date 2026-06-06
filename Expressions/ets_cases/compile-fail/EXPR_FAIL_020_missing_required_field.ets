// @expect-error: missing required field y
interface IRequired_20 {
  x: number
  y: number
}
let p2: IRequired_20 = { x: 1 }
