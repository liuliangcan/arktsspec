// Expected runtime:
// caught
enum ColorFromValueMiss {
  Red,
  Green,
  Blue = 5
}

try {
  ColorFromValueMiss.fromValue(6)
  console.info("miss")
} catch (e) {
  console.info("caught")
}
