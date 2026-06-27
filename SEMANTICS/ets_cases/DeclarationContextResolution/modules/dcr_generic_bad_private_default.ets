class DcrGenericPrivateInner {
  value: int = 1
}

// @expect-error: ESE1236581 Type 'DcrGenericPrivateInner' used in export declaration(s) is not exported.
export class DcrGenericBadBox<T = DcrGenericPrivateInner> {}
