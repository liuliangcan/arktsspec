// Expected runtime:
// Red
enum ColorByName {
  Red,
  Green
}

let color = ColorByName.getValueOf("Red")
console.info(color.getName())

