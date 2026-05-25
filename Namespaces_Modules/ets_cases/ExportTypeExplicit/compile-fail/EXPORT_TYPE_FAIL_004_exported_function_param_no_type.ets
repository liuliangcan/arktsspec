// @expect-error: ESY0194 Parameter declaration should have an explicit type annotation.
export function exportTypeFail004Add(left, right: int): int {
  return left + right
}
