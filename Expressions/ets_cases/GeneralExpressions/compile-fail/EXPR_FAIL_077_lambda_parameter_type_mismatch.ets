// @expect-error: lambda parameter type is incompatible with contextual function type
function use_077(f: (n: number) => number): number {
  return f(1)
}

let result_077 = use_077((s: string): number => 1)
