class LambdaSubFail014Base {}
class LambdaSubFail014Derived extends LambdaSubFail014Base {}

type LambdaSubFail014Narrow = (p: LambdaSubFail014Base) => LambdaSubFail014Derived
type LambdaSubFail014Wide = (p: LambdaSubFail014Derived) => LambdaSubFail014Base
type LambdaSubFail014Union = LambdaSubFail014Narrow | LambdaSubFail014Wide

function useUnion(f: LambdaSubFail014Union): void {
  // @expect-error: ESE0318 Type '(((p1: LambdaSubFail014Base) => LambdaSubFail014Derived))|(((p1: LambdaSubFail014Derived) => LambdaSubFail014Base))' cannot be assigned to type '((p1: LambdaSubFail014Base) => LambdaSubFail014Derived)'
  let onlyNarrow: LambdaSubFail014Narrow = f
}
