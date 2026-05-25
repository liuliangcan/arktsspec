class OverloadPass012Receiver {}

function overloadPass012Read(this: OverloadPass012Receiver): string {
  return 'receiver'
}

function overloadPass012ReadValue(this: OverloadPass012Receiver, p: string): string {
  return p
}

overload overloadPass012Call { overloadPass012Read, overloadPass012ReadValue }

function main(): void {
  let c: OverloadPass012Receiver = new OverloadPass012Receiver()
  arktest.assertEQ(overloadPass012Call(c), 'receiver')
  arktest.assertEQ(overloadPass012Call(c, 'ark'), 'ark')
}
