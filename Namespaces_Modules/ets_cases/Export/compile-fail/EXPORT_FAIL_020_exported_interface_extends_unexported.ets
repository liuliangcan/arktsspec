interface ExportFail020HiddenInterface {
  value(): int
}

// KNOWN_ISSUE: spec expects a compile-time error because the exported interface extends an unexported interface, but current WSL compiler passes.
// @expect-error: Type 'ExportFail020HiddenInterface' used in export declaration(s) should be rejected.
export interface ExportFail020PublicInterface extends ExportFail020HiddenInterface {
  other(): int
}
