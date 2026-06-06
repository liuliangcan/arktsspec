// @expect-error: nullish coalescing cannot be mixed with && or || without parentheses
let a = true && null ?? "default"
