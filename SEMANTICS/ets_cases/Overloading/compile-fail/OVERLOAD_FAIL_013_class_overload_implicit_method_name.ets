class OverloadFail013Class {
  read(p: int): int {
    return p
  }

  read(p: string): string {
    return p
  }

  other(p: boolean): boolean {
    return p
  }

  // @expect-error: ESE0389 The overloaded name 'read' can't refer to a function with overload signatures.
  overload call { read, other }
}
