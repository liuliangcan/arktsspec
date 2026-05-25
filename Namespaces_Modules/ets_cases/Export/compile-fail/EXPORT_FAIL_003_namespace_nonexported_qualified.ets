namespace ExportFail003NS {
  let hidden: int = 3

  export function value(): int {
    return hidden
  }
}

// @expect-error: ESE0206 'hidden' is not exported in 'ExportFail003NS'
let value: int = ExportFail003NS.hidden
