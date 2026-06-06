// Expected runtime:
// caught negative index
function getNegativeIndex(): int {
  return -1
}
let arr = [1, 2, 3]
try {
  let idx = getNegativeIndex()
  let val = arr[idx]
} catch (e) {
  console.info("caught negative index")
}
