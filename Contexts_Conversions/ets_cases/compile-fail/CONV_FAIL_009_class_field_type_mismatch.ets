// @expect-error: Type 'string' is not assignable to type 'int'.
class C {
  f: int = "wrong"
}
