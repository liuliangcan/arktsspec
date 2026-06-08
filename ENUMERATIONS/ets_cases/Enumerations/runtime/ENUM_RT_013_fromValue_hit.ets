// Expected runtime:
// Blue
enum ColorFromValue {
  Red,
  Green,
  Blue = 5
}

let color = ColorFromValue.fromValue(5)
console.info(color.getName())

