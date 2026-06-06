// @expect-error: enum initializer cannot use a function call without explicit following initializers
function getValue(): int { return 5 }
enum E {
  A = getValue(),
  B
}
