class AnnoFail005Payload {}

@interface AnnoFail005Invalid {
  // @expect-error: Annotation field type must be numeric, boolean, string, enum, or arrays of those types.
  payload: AnnoFail005Payload
}

