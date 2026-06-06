// @expect-error: non-nullish string is not assignable to number
let maybe_078: string | undefined = "x"
let n_078: number = maybe_078!
