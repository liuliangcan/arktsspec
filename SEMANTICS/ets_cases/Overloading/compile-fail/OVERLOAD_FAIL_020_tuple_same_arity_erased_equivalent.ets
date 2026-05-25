function overloadFail020Value(p: [int, int]): int {
  return p[0]
}

// @expect-error: ESE0131 Function overloadFail020Value with this assembly signature already declared.
function overloadFail020Value(p: [string, string]): string {
  return p[0]
}
