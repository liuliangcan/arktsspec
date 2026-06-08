// @expect-error: All items of non-Integer enumeration should be explicitly initialized.
enum FloatBaseEnumWithImplicitMember: float {
  A = 1.0f,
  B
}
