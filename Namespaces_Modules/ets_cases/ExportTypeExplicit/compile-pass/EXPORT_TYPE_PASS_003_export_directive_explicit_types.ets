let exportTypePass003Value: int = 3

function exportTypePass003Read(): int {
  return exportTypePass003Value
}

export { exportTypePass003Value, exportTypePass003Read }

function main(): void {
  arktest.assertEQ(exportTypePass003Read(), 3)
}
