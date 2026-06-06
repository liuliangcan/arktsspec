class Point_93 {
  x: number = 0
  y: number = 0
}
function main(): void {
  let p1 = new Point_93()
  let p2 = new Point_93()
  let p3 = p1
  let a = p1 == p2
  arktest.assertTrue(!a)
  let b = p1 == p3
  arktest.assertTrue(b)
  let c = p1 === p2
  arktest.assertTrue(!c)
  let d = p1 === p3
  arktest.assertTrue(d)
}
