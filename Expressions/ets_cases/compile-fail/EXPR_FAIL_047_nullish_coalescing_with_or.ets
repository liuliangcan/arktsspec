// @expect-error: nullish coalescing cannot be mixed with && or || without parentheses
let b = false || undefined ?? "default"
