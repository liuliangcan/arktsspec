// Known issue: a bare return inside a static initialization block compiles successfully.
// Spec basis: return statements terminate a current function, method, constructor, or lambda.
// Static initialization block is not listed as a valid return context.
class StaticBlockKnownIssue001 {
  static value: int = 0

  static {
    StaticBlockKnownIssue001.value = 1
    return
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockKnownIssue001.value, 1)
}
