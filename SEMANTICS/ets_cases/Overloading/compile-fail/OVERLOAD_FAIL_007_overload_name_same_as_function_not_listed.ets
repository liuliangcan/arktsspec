function overloadFail007Call(p: int): int {
  return p
}

function overloadFail007Other(p: string): string {
  return p
}

// @expect-error: ESE0397 Method with the same name as overload declaration 'overloadFail007Call', overloadlist must list this medhod.
overload overloadFail007Call { overloadFail007Other }
