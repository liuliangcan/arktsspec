export interface ExportTypePass006Interface {
  get value(): int
  set value(v: int)
  run(p: int): int
  echo(s: string): string {
    return s
  }
}

class ExportTypePass006Impl implements ExportTypePass006Interface {
  private raw: int = 6

  get value(): int {
    return this.raw
  }

  set value(v: int) {
    this.raw = v
  }

  run(p: int): int {
    return p + this.raw
  }
}

function main(): void {
  let v: ExportTypePass006Interface = new ExportTypePass006Impl()
  arktest.assertEQ(v.value, 6)
  v.value = 60
  arktest.assertEQ(v.run(1), 61)
  arktest.assertEQ(v.echo('ok'), 'ok')
}
