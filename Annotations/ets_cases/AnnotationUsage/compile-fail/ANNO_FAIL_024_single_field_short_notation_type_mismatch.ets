@interface AnnoFail024Single {
  count: int
}

// @expect-error: Single-field annotation short notation value must match the field type.
@AnnoFail024Single("bad")
class AnnoFail024Class {}
