// @expect-error: No matching call signature for keep(Other)
class Base {}
class SomeType {}
class Other {}

function keep<T extends Base | SomeType>(x: T): T {
  return x
}

let x: Other = keep<Other>(new Other())
