export interface I1 {
  foo1(s: string): string

  foo(s: string): string {
    return s
  }
}

export interface I2 {
  foo(s: string): string {
    return s
  }

  foo2(s: int): int
}
