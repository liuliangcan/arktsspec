class LambdaSubFail003Base {}
class LambdaSubFail003Derived extends LambdaSubFail003Base {}

// @expect-error: ESE0318 Type '((p1: LambdaSubFail003Derived) => LambdaSubFail003Base)' cannot be assigned to type '((p1: LambdaSubFail003Base) => LambdaSubFail003Base)'
let f: (p: LambdaSubFail003Base) => LambdaSubFail003Base =
  (p: LambdaSubFail003Derived): LambdaSubFail003Base => p
