// Expected runtime:
// caught undefined nonnull
let v: string | undefined = undefined
try {
  let s = v!
} catch (e) {
  console.info("caught undefined nonnull")
}
