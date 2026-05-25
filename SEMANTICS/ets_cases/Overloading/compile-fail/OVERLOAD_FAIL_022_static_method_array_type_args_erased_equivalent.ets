class OverloadFail022Box {
  static read(p: Array<string>): string {
    return p[0]
  }

  // @expect-error: ESE0131 Function read with this assembly signature already declared.
  static read(p: Array<int>): int {
    return p[0]
  }
}
