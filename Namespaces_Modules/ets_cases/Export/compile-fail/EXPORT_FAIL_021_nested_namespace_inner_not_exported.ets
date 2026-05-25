export namespace ExportFail021Outer {
  namespace Inner {
    export class Value {
      get(): int {
        return 21
      }
    }
  }
}

// @expect-error: ESE0206 'Inner' is not exported in 'ExportFail021Outer'
let v: ExportFail021Outer.Inner.Value = new ExportFail021Outer.Inner.Value()
