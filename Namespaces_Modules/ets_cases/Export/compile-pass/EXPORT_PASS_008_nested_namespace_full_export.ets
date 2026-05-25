export namespace ExportPass008Outer {
  export namespace Inner {
    export class Value {
      get(): int {
        return 8
      }
    }
  }
}

function main(): void {
  let v: ExportPass008Outer.Inner.Value = new ExportPass008Outer.Inner.Value()
  arktest.assertEQ(v.get(), 8)
}
