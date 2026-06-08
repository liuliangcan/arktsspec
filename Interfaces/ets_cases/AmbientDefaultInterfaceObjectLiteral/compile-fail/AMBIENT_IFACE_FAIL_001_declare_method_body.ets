// @expect-error: ESE0083 Native, Abstract and Declare methods cannot have body.
export declare interface I1 {
  default foo(s: string): string {
    return s
  }
}
