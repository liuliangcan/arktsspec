function annoFail006Value(): string {
  return "x"
}

@interface AnnoFail006Invalid {
  // @expect-error: Annotation field default value must be a constant expression.
  name: string = annoFail006Value()
}

