// Expected runtime:
// oNe
enum DuplicateValueReverseIndex {
  One = 1,
  one = 1,
  oNe = 1
}

console.info(DuplicateValueReverseIndex[DuplicateValueReverseIndex.fromValue(1)])
