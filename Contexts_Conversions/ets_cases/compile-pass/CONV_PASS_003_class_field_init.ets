class C {
  f: string = "aa"
}

function main(): void {
  let obj = new C()
  arktest.assertTrue(obj.f == "aa")
}
