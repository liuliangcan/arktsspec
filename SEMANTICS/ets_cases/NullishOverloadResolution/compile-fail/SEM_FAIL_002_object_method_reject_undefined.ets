// @expect-error: Type 'undefined' cannot be assigned to parameter type 'Object'
class SemFail002ObjectReceiver {
  testedMethod(p: Object): void {}
}

function main(): void {
  let c: SemFail002ObjectReceiver = new SemFail002ObjectReceiver()
  c.testedMethod(undefined)
}
