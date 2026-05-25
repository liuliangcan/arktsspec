function overloadPass003Number(p: number): string {
  return 'number'
}

function overloadPass003Int(p: int): string {
  return 'int'
}

overload overloadPass003Select { overloadPass003Number, overloadPass003Int }

function main(): void {
  arktest.assertEQ(overloadPass003Select(1), 'number')
  arktest.assertEQ(overloadPass003Int(1), 'int')
}
