export class OverloadPass022C {
  bar(): string {
    return 'instance'
  }
}

export function overloadPass022Receiver(this: OverloadPass022C): string {
  return 'receiver'
}
