export class DcrGenericPublicInner {
  value: int = 1
}

class DcrGenericPrivateInner {
  value: int = 1
}

export class DcrGenericBox<T = DcrGenericPublicInner> {
  getValue(): int {
    return 1
  }
}

export function dcrGenericDefaultFunction<T = DcrGenericPublicInner>(): int {
  return 1
}
