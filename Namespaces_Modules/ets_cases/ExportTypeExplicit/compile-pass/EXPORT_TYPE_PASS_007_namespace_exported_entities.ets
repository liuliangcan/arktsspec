namespace ExportTypePass007NS {
  export let value: int = 7
  export const text: string = 'ns'

  export function read(): int {
    return value
  }
}

function main(): void {
  arktest.assertEQ(ExportTypePass007NS.read(), 7)
  arktest.assertEQ(ExportTypePass007NS.text, 'ns')
}
