// @expect-error: Type 'null' cannot be assigned to parameter type 'Object'
class SemFail001ObjectReceiver {
  testedMethod(p: Object): void {}
}

function main(): void {
  let c: SemFail001ObjectReceiver = new SemFail001ObjectReceiver()
  c.testedMethod(null)
}
