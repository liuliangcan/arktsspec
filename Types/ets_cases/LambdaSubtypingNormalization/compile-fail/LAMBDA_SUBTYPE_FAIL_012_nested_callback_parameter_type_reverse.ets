class LambdaSubFail012Base {}
class LambdaSubFail012Derived extends LambdaSubFail012Base {}

type LambdaSubFail012NarrowCallback = (p: LambdaSubFail012Base) => LambdaSubFail012Derived
type LambdaSubFail012WideCallback = (p: LambdaSubFail012Derived) => LambdaSubFail012Base

let source: (cb: LambdaSubFail012NarrowCallback) => int =
  (cb: LambdaSubFail012NarrowCallback): int => 12

// @expect-error: ESE0318 Type '((p1: ((p1: LambdaSubFail012Base) => LambdaSubFail012Derived)) => Int)' cannot be assigned to type '((p1: ((p1: LambdaSubFail012Derived) => LambdaSubFail012Base)) => Int)'
let target: (cb: LambdaSubFail012WideCallback) => int = source
