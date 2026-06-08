// @expect-error: safe indexing cannot be used as assignment target
let arr_095: number[] | null = [1, 2]
arr_095?.[0] = 3
