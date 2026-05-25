interface I1 {
  foo1(s: string): string
  foo(s: string): string {
    return s
  }
}

// @expect-error: ESE0370 Merging declarations is not supported, please keep all definitions of classes, interfaces and enums compact in the codebase.
declare interface I1 {
  foo1(s: string): string
  default foo(s: int): int
}
