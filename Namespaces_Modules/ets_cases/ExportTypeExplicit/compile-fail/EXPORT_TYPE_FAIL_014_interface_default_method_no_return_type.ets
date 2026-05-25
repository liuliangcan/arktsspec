export interface ExportTypeFail014Interface {
  // @expect-error: ESE71336 Exported function 'echo' requires type annotation.
  echo(s: string) {
    return s
  }
}
