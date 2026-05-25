export class ExportFail017Value {
  private raw: int = 17

  // @expect-error: ESE71336 Exported function 'value' requires type annotation.
  get value() {
    return this.raw
  }
}
