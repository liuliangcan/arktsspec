class LambdaSubFail010Base {}
class LambdaSubFail010Derived extends LambdaSubFail010Base {}

let source: (p: LambdaSubFail010Derived) => LambdaSubFail010Base =
  (p: LambdaSubFail010Derived): LambdaSubFail010Base => p

// @expect-error: ESE0318 Type '((p1: LambdaSubFail010Derived) => LambdaSubFail010Base)' cannot be assigned to type '((p1: LambdaSubFail010Base) => LambdaSubFail010Base)'
let target: (p: LambdaSubFail010Base) => LambdaSubFail010Base = source
