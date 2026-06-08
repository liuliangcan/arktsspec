function overloadPass018Wide(p: number): string {
  return 'wide'
}

function overloadPass018Narrow(p: int): string {
  return 'narrow'
}

overload overloadPass018Select { overloadPass018Narrow, overloadPass018Wide }

function main(): void {
  arktest.assertEQ(overloadPass018Select(18), 'narrow')
}
