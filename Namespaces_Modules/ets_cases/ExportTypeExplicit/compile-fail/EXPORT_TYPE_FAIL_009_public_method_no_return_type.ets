export class ExportTypeFail009Class {
  // @expect-error: ESE71336 Exported function 'read' requires type annotation.
  public read(p: int) {
    return p
  }
}
