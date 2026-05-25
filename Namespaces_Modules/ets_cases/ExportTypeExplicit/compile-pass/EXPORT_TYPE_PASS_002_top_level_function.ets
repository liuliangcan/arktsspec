export function exportTypePass002Add(left: int, right: int): int {
  return left + right
}

function main(): void {
  arktest.assertEQ(exportTypePass002Add(2, 3), 5)
}
