export class ExportTypeFail010Class {
  // @expect-error: ESE71336 Exported function 'read' requires type annotation.
  protected read(p: int) {
    return p
  }
}
