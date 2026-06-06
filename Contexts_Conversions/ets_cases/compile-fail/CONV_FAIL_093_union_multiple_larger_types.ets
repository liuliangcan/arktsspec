// @expect-error: Cannot widen 'int' to union type 'long | double': multiple larger types exist.
let i: int = 100
let u: long | double = i
