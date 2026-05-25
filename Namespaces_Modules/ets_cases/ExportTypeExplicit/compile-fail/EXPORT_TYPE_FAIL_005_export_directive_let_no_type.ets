let exportTypeFail005Value = 5

// @expect-error: ESE71336 Exported variable 'exportTypeFail005Value' requires type annotation.
export { exportTypeFail005Value }
