// @expect-error: ESE0063 Target type for class composite needs to be an object type, found 'Any'
let a: Any = { k: 1 }
let x = a["k"]
