@interface AnnoFail008Name {
  name: string
}

function annoFail008Value(): string {
  return "dynamic"
}

// @expect-error: Annotation field value must be a constant expression.
@AnnoFail008Name({name: annoFail008Value()})
class AnnoFail008Class {}

