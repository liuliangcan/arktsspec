// Expected runtime:
// 10
enum ColorValueOf {
  Red,
  Green = 10,
  Blue
}

let color: ColorValueOf = ColorValueOf.Green
console.info(`${color.valueOf()}`)
