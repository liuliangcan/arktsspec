class OverloadFail027C {
  hit(): string {
    return 'instance'
  }
}

// @expect-error: ESE0081 The extension function 'hit' has the same name with public method in class OverloadFail027C
function hit(this: OverloadFail027C): string {
  return 'receiver'
}
