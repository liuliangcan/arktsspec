export class ExportTypePass004Class {
  public count: int = 4
  protected base: int = 40
  private hidden = 400

  public readCount(): int {
    return this.count
  }

  protected readBase(): int {
    return this.base
  }

  public readHidden(): int {
    return this.hidden
  }
}

function main(): void {
  let v: ExportTypePass004Class = new ExportTypePass004Class()
  arktest.assertEQ(v.readCount(), 4)
  arktest.assertEQ(v.readHidden(), 400)
}
