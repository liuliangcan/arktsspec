function overloadFail003Value(p: string): string {
  return p
}

function overloadFail003Value(p: int): int {
  return p
}

// @expect-error: ESE0318 Type 'String' cannot be assigned to type 'Int'
let overloadFail003Result: int = overloadFail003Value('ark')
