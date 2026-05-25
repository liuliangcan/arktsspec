class LambdaSubFail002Base {}
class LambdaSubFail002Derived extends LambdaSubFail002Base {}

// @expect-error: ESE0318 Type '((p1: LambdaSubFail002Base) => LambdaSubFail002Base)' cannot be assigned to type '((p1: LambdaSubFail002Base) => LambdaSubFail002Derived)'
let f: (p: LambdaSubFail002Base) => LambdaSubFail002Derived =
  (p: LambdaSubFail002Base): LambdaSubFail002Base => new LambdaSubFail002Base()
