// @expect-error: compound assignment result is not assignable to array element type
let arr_091: number[] = [1]
arr_091[0] += "text"
