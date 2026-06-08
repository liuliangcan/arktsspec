// @expect-error: ESE170021 Static members cannot reference class type parameters 'T'
class CallableFail008<T> {
  static $_instantiate(factory: () => CallableFail008<T>): CallableFail008<T> {
    return factory()
  }
}
