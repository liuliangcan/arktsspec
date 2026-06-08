// Expected runtime:
// caught
let arr = [1, 2, 3]
try {
  let val = arr[10]
} catch (e) {
  console.info("caught")
}
