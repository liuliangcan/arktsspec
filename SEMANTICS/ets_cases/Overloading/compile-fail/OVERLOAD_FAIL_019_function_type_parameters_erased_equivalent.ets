function overloadFail019Value(cb: (p: int) => string): string {
  return cb(19)
}

// @expect-error: ESE0131 Function overloadFail019Value with this assembly signature already declared.
function overloadFail019Value(cb: (p: string) => int): int {
  return cb('ark')
}
