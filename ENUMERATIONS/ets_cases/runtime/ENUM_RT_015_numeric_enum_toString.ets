// Expected runtime:
// 10
enum ColorToString {
  Red,
  Green = 10,
  Blue
}

let color: ColorToString = ColorToString.Green
console.info(color.toString())
