@Retention("RUNTIME")
@interface AnnoFail026Runtime {
  name: string
}

// @expect-error: An implicitly declared annotation class cannot be used in a class extension clause.
class AnnoFail026Child extends AnnoFail026Runtime {}
