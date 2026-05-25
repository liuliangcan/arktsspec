export namespace ExportFail022Outer {
  export namespace Inner {
    class Value {
      get(): int {
        return 22
      }
    }
  }
}

// @expect-error: ESE0206 'Value' is not exported in 'Inner'
let v: ExportFail022Outer.Inner.Value = new ExportFail022Outer.Inner.Value()
