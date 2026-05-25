// @expect-error: ESE0318 Type '((p1: Int, ...p2: Array<Int>) => Int)' cannot be assigned to type '((p1: Int, p2: Int) => Int)'
let f: (p: int, q: int) => int = (p: int, ...rest: int[]): int => p + rest[0]
