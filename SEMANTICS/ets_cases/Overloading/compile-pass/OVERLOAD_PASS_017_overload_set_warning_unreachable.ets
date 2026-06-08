function overloadPass017Number(p: number): string {
  return 'number'
}

function overloadPass017NumberOrString(p: number | string): string {
  return 'number-or-string'
}

function overloadPass017String(p: string): string {
  return 'string'
}

overload overloadPass017Select {
  overloadPass017Number,
  overloadPass017NumberOrString,
  overloadPass017String
}

function main(): void {
  arktest.assertEQ(overloadPass017Select(17), 'number')
  arktest.assertEQ(overloadPass017Select('ark'), 'number-or-string')
}
