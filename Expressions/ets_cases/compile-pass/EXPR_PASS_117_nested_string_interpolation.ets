function main(): void {
  let x = 1
  let y = 2
  let str = `Point(${x}, ${y})`
  arktest.assertTrue(str == "Point(1, 2)")
  let arr = [1, 2, 3]
  let arrStr = `Array: ${arr.join(", ")}`
  arktest.assertTrue(arrStr == "Array: 1, 2, 3")
}
