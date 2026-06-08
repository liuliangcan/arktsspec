// @expect-error: cannot modify const variable in lambda
const x = 5
let f = () => {
  x = 10
}
