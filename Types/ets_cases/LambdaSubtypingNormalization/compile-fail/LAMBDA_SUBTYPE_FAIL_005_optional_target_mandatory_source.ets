// @expect-error: ESE0318 Type '((p1: Int) => undefined)' cannot be assigned to type '((p1: Int|undefined, p2: String|undefined) => undefined)'
let f: (p?: int, q?: string) => void = (p: int): void => {}
