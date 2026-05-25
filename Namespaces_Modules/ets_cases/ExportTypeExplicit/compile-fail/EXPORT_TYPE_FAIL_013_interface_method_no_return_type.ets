export interface ExportTypeFail013Interface {
  // @expect-error: ESE71336 Exported function 'run' requires type annotation.
  run(p: int)
}
