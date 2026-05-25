class ExportFail010HiddenBase {
  value(): int {
    return 10
  }
}

// @expect-error: ESE1236581 Type 'ExportFail010HiddenBase' used in export declaration(s) is not exported.
export class ExportFail010Derived extends ExportFail010HiddenBase {}
