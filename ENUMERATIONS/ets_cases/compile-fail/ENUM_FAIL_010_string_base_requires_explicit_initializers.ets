// @expect-error: All items of non-Integer enumeration should be explicitly initialized.
enum MissingStringInitializers: string {
  A,
  B
}
