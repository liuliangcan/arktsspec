export namespace ExportFail004NS {
  let hidden: int = 4

  export function value(): int {
    return hidden
  }
}

// @expect-error: ESE0206 'hidden' is not exported in 'ExportFail004NS'
let value: int = ExportFail004NS.hidden
