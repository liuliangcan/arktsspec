type LambdaSubFail008Union = ((p: int) => int) | ((p: string) => string)

let f: LambdaSubFail008Union = (p: int): int => p + 1

// @expect-error: ESE0289 This expression is not callable.
let value: int = f(1)
