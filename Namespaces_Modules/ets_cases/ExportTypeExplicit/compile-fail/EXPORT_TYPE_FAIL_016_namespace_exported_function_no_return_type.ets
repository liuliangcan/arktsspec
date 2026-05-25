namespace ExportTypeFail016NS {
  // @expect-error: ESE71336 Exported function 'read' requires type annotation.
  export function read() {
    return 16
  }
}
