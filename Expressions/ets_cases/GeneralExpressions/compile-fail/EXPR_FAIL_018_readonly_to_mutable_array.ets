// @expect-error: cannot assign readonly array to mutable array
let readonly_arr: readonly number[] = [1, 2, 3]
let mutable_arr: number[] = readonly_arr
