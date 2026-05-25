class LambdaSubFail013Base {}
class LambdaSubFail013Derived extends LambdaSubFail013Base {}

let source: (p: LambdaSubFail013Derived, ...rest: LambdaSubFail013Derived[]) => LambdaSubFail013Base =
  (p: LambdaSubFail013Derived, ...rest: LambdaSubFail013Derived[]): LambdaSubFail013Base => p

// @expect-error: ESE0318 Type '((p1: LambdaSubFail013Derived, ...p2: Array<LambdaSubFail013Derived>) => LambdaSubFail013Base)' cannot be assigned to type '((p1: LambdaSubFail013Base, ...p2: Array<LambdaSubFail013Base>) => LambdaSubFail013Base)'
let target: (p: LambdaSubFail013Base, ...rest: LambdaSubFail013Base[]) => LambdaSubFail013Base = source
