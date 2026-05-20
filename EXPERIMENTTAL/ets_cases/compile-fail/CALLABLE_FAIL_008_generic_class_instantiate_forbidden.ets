// @expect-error: Static $_instantiate in a generic class cannot reference class type parameter T
class CallableFail008<T> {
  static $_instantiate(factory: () => CallableFail008<T>): CallableFail008<T> {
    return factory()
  }
}
