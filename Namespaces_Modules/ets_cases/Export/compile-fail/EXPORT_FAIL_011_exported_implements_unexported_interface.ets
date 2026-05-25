interface ExportFail011HiddenInterface {
  value(): int
}

// KNOWN_ISSUE: spec expects a compile-time error because the exported class implements an unexported interface, but current WSL compiler passes.
// @expect-error: Type 'ExportFail011HiddenInterface' used in export declaration(s) should be rejected.
export class ExportFail011Impl implements ExportFail011HiddenInterface {
  value(): int {
    return 11
  }
}
