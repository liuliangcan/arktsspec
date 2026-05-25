namespace ExportPass003NS {
  let hiddenValue: int = 1

  export function readHiddenInside(): int {
    return hiddenValue
  }

  export let exportedValue: int = 3
}

function main(): void {
  arktest.assertEQ(ExportPass003NS.readHiddenInside(), 1)
  arktest.assertEQ(ExportPass003NS.exportedValue, 3)
}
