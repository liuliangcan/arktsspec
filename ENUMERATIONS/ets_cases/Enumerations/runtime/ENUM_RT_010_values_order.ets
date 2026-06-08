// Expected runtime:
// Red
// Green
// Blue
enum ColorValues {
  Red,
  Green,
  Blue = 5
}

let values = ColorValues.values()
console.info(values[0].getName())
console.info(values[1].getName())
console.info(values[2].getName())

