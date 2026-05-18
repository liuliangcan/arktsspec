// @expect-error: ESE0114 Bad operand type, the types of the operands must be numeric, same enumeration, or boolean type.
let a: Any = "s"
let r = a < "z"
