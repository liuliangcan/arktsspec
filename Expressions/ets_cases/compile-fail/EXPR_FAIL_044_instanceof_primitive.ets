// @expect-error: parameterized generic type is not preserved for instanceof
class Box<T> {}
let x: Object = new Box<int>()
let isBox = x instanceof Box<int>
