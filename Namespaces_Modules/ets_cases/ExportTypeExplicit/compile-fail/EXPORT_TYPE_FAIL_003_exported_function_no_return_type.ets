// @expect-error: ESE71336 Exported function 'exportTypeFail003Add' requires type annotation.
export function exportTypeFail003Add(left: int, right: int) {
  return left + right
}
