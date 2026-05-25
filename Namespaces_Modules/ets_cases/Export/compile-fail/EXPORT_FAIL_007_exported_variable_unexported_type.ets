class ExportFail007HiddenType {
  value: int = 7
}

// @expect-error: ESE1236581 Type 'ExportFail007HiddenType' used in export declaration(s) is not exported.
export let exportFail007Value: ExportFail007HiddenType = new ExportFail007HiddenType()
