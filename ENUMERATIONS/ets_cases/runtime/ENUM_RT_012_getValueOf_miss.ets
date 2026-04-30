// Expected runtime:
// caught
enum ColorByNameMiss {
  Red,
  Green
}

try {
  ColorByNameMiss.getValueOf("Blue")
  console.info("miss")
} catch (e) {
  console.info("caught")
}
