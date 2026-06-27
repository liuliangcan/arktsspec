// Spec says BYTECODE/RUNTIME retention implicitly declares an abstract class
// with the annotation name and readonly fields. Current compiler still reports
// "Annotations cannot be used as a type".
@Retention("RUNTIME")
@interface AnnoKnownIssue002Runtime {
  name: string
  attrs: int[]
}

function annoKnownIssue002Use(a: AnnoKnownIssue002Runtime): void {
  let n: string = a.name
  let attrs: readonly int[] = a.attrs
  arktest.assertEQ(n, n)
  arktest.assertTrue(attrs.length >= 0)
}
