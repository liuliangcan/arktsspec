// Expected runtime:
// Green
enum ColorGetName {
  Red,
  Green = 10,
  Blue
}

let color: ColorGetName = ColorGetName.Green
console.info(color.getName())
