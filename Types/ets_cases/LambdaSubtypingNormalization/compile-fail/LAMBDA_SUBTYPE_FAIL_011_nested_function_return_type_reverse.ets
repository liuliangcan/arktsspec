class LambdaSubFail011Base {}
class LambdaSubFail011Derived extends LambdaSubFail011Base {}

type LambdaSubFail011InnerSource = (p: LambdaSubFail011Derived) => LambdaSubFail011Base
type LambdaSubFail011InnerTarget = (p: LambdaSubFail011Base) => LambdaSubFail011Base

let source: () => LambdaSubFail011InnerSource = (): LambdaSubFail011InnerSource => {
  return (p: LambdaSubFail011Derived): LambdaSubFail011Base => p
}

// @expect-error: ESE0318 Type '(() => ((p1: LambdaSubFail011Derived) => LambdaSubFail011Base))' cannot be assigned to type '(() => ((p1: LambdaSubFail011Base) => LambdaSubFail011Base))'
let target: () => LambdaSubFail011InnerTarget = source
