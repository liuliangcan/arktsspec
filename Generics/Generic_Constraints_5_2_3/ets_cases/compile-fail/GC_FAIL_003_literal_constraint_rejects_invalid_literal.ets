// @expect-error: Type argument '"cc"' should be a subtype of '"aa"|"bb"' constraint
class Exotic<T extends 'aa' | 'bb'> {}

let x: Exotic<'cc'> = new Exotic<'cc'>()
