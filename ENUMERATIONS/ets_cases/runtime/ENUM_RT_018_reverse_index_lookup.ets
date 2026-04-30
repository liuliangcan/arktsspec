// Expected runtime:
// Green
enum ColorReverseLookup {
  Red,
  Green = 10,
  Blue
}

let color: ColorReverseLookup = ColorReverseLookup.Green
console.info(ColorReverseLookup[color])
