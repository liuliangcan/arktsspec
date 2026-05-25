export class ExportTypeFail012Class {
  private raw: int = 12

  // @expect-error: ESY0194 Parameter declaration should have an explicit type annotation.
  set value(v) {
    this.raw = v
  }
}
