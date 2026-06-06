// @expect-error: parameterized generic type is not valid as instanceof target
class GenericBox_073<T> {}
let box_073 = new GenericBox_073<string>()
let ok_073 = box_073 instanceof GenericBox_073<string>
