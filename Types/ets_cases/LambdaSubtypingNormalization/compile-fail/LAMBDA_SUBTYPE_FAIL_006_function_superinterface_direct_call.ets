let f: Function = (): int => 6

// @expect-error: ESE0002 Type 'Function' has no call signatures.
let value: int = f()
