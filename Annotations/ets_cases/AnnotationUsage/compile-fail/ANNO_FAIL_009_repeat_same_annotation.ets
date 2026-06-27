@interface AnnoFail009Mark {
  value: string
}

@AnnoFail009Mark({value: "a"})
// @expect-error: Repeatable annotations are not supported.
@AnnoFail009Mark({value: "b"})
class AnnoFail009Class {}

