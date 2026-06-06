// Expected runtime:
// caught null pointer
let v: string | null = null
try {
  let s = v!
} catch (e) {
  console.info("caught null pointer")
}
