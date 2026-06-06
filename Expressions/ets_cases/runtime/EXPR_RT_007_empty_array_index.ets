// Expected runtime:
// caught empty array index
let arr: number[] = []
try {
  let val = arr[0]
} catch (e) {
  console.info("caught empty array index")
}
