class OverloadFail015Box {
  constructor() {}

  constructor(p: int) {}
}

// @expect-error: ESE0127 No matching construct signature for OVERLOAD_FAIL_015_constructor_no_matching.OverloadFail015Box("ark")
let overloadFail015Value: OverloadFail015Box = new OverloadFail015Box('ark')
