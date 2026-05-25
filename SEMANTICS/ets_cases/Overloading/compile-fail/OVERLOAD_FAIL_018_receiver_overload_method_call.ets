class OverloadFail018Receiver {}

function overloadFail018Read(this: OverloadFail018Receiver): string {
  return 'receiver'
}

function overloadFail018ReadString(this: OverloadFail018Receiver, p: string): string {
  return p
}

overload overloadFail018Call { overloadFail018Read, overloadFail018ReadString }

let overloadFail018Value: OverloadFail018Receiver = new OverloadFail018Receiver()

// @expect-error: ESE0087 Property 'overloadFail018Call' does not exist on type 'OverloadFail018Receiver'
let overloadFail018Result: string = overloadFail018Value.overloadFail018Call()
