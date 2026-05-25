class OverloadFail023Box {
  constructor(p: Array<string>) {}

  // @expect-error: ESE0131 Function constructor with this assembly signature already declared.
  constructor(p: Array<int>) {}
}
