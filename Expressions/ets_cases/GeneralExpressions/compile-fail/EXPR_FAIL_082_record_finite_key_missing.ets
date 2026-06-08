// @expect-error: finite Record key must be one of the declared literal keys
type Keys_082 = "left" | "right"
type R_082 = Record<Keys_082, number>
let r_082: R_082 = { "left": 1, "right": 2 }
let value_082 = r_082["middle"]
