type R = Record<string, number>
type Keys = "a" | "b"
type R2 = Record<Keys, number>
function main(): void {
  let r: R = { "x": 1, "y": 2 }
  let val = r["x"]
  arktest.assertTrue(val == 1)
  let r2: R2 = { "a": 1, "b": 2 }
  let a = r2["a"]
  arktest.assertTrue(a == 1)
}
