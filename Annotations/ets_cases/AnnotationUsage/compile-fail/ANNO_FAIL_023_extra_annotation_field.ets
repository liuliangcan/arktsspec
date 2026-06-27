@interface AnnoFail023Info {
  name: string
}

// @expect-error: Annotation usage cannot provide fields not declared by the annotation.
@AnnoFail023Info({name: "ok", extra: "bad"})
class AnnoFail023Class {}
