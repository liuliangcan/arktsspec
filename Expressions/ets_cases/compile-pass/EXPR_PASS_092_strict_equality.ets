function main(): void {
  let a = 5 === 5
  arktest.assertTrue(a)
  let b = null === undefined
  arktest.assertTrue(!b)
  let c = null == undefined
  arktest.assertTrue(c)
  let d = null === null
  arktest.assertTrue(d)
  let e = undefined === undefined
  arktest.assertTrue(e)
}
