class ExportFail008HiddenType {
  value: int = 8
}

// @expect-error: ESE1236581 Type 'ExportFail008HiddenType' used in export declaration(s) is not exported.
export function exportFail008Function(p: ExportFail008HiddenType): int {
  return p.value
}
