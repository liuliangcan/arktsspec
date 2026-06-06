class Person_33 {
  name?: string
}
function main(): void {
  let p: Person_33 | null = null
  let name = p?.name
  arktest.assertTrue(name == undefined)
  let p2 = new Person_33()
  let name2 = p2?.name
  arktest.assertTrue(name2 == undefined)
}
