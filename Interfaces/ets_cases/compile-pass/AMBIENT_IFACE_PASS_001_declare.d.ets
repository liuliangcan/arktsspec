export declare interface I1 {
  foo1(s: string): string
  default foo(s: string): string
}

export declare interface I2 {
  default foo(s: string): string
  foo2(s: int): int
}
