// @expect-error: ESE0318 Type '((p1: Int) => Int)' cannot be assigned to type '(() => Int)'
let f: () => int = (p: int): int => p
