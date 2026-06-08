declare class BadAmbientClass {
  // @expect-error: ESE125125 Initializers are not allowed in ambient contexts: value
  value: int = 1

  // @expect-error: ESY0331 Ambient functions, constructors, and methods cannot have bodies.
  method(): int {
    return 1
  }
}
