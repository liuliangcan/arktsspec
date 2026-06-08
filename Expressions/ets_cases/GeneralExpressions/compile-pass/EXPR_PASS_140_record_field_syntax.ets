type R_140 = Record<string, number>

function main(): void {
  let r: R_140 = { "count": 3 }
  arktest.assertTrue(r["count"] == 3)
  r["count"] = 4
  arktest.assertTrue(r["count"] == 4)
}
