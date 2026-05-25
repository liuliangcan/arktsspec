function overloadFail002Value(p: Array<string>): string {
  return 's'
}

// @expect-error: ESE0131 Function overloadFail002Value with this assembly signature already declared.
function overloadFail002Value(p: Array<int>): int {
  return 2
}
