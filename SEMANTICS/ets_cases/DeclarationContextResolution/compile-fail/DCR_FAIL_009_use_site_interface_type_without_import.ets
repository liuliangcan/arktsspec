// @expect-error: ESE0371 Cannot find type 'DcrExportedInterfaceSymbol'.
function dcrUseInterface(v: DcrExportedInterfaceSymbol): int {
  return v.getValue()
}
