type R_139 = Record<string, number>

function main(): void {
  let r: R_139 = { "a": 1 }
  let present = r["a"]
  let missing = r["missing"]
  arktest.assertTrue(present == 1)
  arktest.assertTrue(missing == undefined)
}
