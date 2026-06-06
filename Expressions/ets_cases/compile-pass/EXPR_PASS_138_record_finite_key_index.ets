type Keys_138 = "left" | "right"
type R_138 = Record<Keys_138, number>

function main(): void {
  let r: R_138 = { "left": 1, "right": 2 }
  arktest.assertTrue(r["left"] == 1)
  r["right"] = 5
  arktest.assertTrue(r["right"] == 5)
}
