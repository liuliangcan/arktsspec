class OverloadFail021Box {
  read(p: Array<string>): string {
    return p[0]
  }

  // @expect-error: ESE0131 Function read with this assembly signature already declared.
  read(p: Array<int>): int {
    return p[0]
  }
}
