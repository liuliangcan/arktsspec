// @expect-error: this is not allowed in a top-level lambda context
let f = () => {
  return this
}
