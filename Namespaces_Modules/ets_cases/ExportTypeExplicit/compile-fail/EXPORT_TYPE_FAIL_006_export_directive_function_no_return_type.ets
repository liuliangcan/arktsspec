function exportTypeFail006Read() {
  return 6
}

// @expect-error: ESE71336 Exported function 'exportTypeFail006Read' requires type annotation.
export { exportTypeFail006Read }
