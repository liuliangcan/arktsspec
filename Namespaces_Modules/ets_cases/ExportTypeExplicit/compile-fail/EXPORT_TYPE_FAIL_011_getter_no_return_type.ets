export class ExportTypeFail011Class {
  private raw: int = 11

  // @expect-error: ESE71336 Exported function 'value' requires type annotation.
  get value() {
    return this.raw
  }
}
