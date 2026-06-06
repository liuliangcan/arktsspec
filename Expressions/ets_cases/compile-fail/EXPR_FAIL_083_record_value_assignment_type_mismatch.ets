// @expect-error: Record value assignment type mismatch
type R_083 = Record<string, number>
let r_083: R_083 = { "a": 1 }
r_083["a"] = "text"
