// @expect-error: boolean branch is not assignable to string | number
let flag_093 = true
let value_093: string | number = flag_093 ? "yes" : false
