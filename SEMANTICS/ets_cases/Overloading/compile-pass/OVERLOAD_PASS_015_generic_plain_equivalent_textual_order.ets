function overloadPass015Value<T>(p: T): string {
  return 'generic'
}

function overloadPass015Value(p: int): string {
  return 'plain'
}

function overloadPass015Other(p: int): string {
  return 'plain'
}

function overloadPass015Other<T>(p: T): string {
  return 'generic'
}

function main(): void {
  arktest.assertEQ(overloadPass015Value(15), 'generic')
  arktest.assertEQ(overloadPass015Other(15), 'plain')
}
