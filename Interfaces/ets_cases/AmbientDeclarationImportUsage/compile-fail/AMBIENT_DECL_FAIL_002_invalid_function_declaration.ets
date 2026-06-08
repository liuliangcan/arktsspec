// @expect-error: ESE0018 Native and Declare methods should have explicit return type.
declare function missingReturn(value: int)

// @expect-error: ESY0328 A parameter initializer is only allowed in a function or constructor implementation.
declare function defaultParameter(value: int = 1): int

// @expect-error: ESY0331 Ambient functions, constructors, and methods cannot have bodies.
declare function withBody(): int {
  return 1
}
