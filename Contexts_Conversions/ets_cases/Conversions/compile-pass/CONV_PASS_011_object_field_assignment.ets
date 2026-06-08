class C {
  f: string = "aa"
}

function main(): void {
  let obj = new C()
  obj.f = "bb"
  arktest.assertTrue(obj.f == "bb")
}
