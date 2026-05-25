interface AmbientBase {
  id(): int
}

interface AmbientWithDefault extends AmbientBase {
  value(s: string): string
  label(prefix: string): string {
    return prefix
  }
}

// @expect-error: ESE0256 Interface has methods
let item: AmbientWithDefault = {
  value(s: string): string {
    return s
  }
}

function main(): void {
  item.value('x')
}
