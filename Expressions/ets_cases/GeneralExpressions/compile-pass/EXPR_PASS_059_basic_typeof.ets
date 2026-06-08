class TypeofBox {}
function main(): void {
  let str = typeof "hello"
  arktest.assertTrue(str == "string")
  let num = typeof 42
  arktest.assertTrue(num == "int")
  let bool = typeof true
  arktest.assertTrue(bool == "boolean")
  let undef = typeof undefined
  arktest.assertTrue(undef == "undefined")
  let box: TypeofBox = {}
  let obj = typeof box
  arktest.assertTrue(obj == "object")
  let func = typeof (() => {})
  arktest.assertTrue(func == "function")
}
