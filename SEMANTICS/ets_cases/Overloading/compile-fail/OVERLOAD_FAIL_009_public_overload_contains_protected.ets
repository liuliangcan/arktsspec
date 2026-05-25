class OverloadFail009Class {
  protected readString(p: string): string {
    return p
  }

  public readInt(p: int): int {
    return p
  }

  // @expect-error: ESE0386 Access modifier mismatch: a 'public' overload requires all methods to be 'public'; a 'protected' overload cannot have 'private' methods.
  public overload read { readString, readInt }
}
