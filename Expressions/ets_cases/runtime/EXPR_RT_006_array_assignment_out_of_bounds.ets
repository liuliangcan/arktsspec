// Expected runtime:
// caught assignment range
let arr = [1, 2, 3]
try {
  arr[3] = 4
} catch (e) {
  console.info("caught assignment range")
}
