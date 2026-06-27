@Retention("RUNTIME")
@interface AnnoFail025Runtime {
  name: string
}

// @expect-error: The only way to get an instance of the implicitly declared annotation class is reflection; new is forbidden.
let annoFail025Value = new AnnoFail025Runtime()
