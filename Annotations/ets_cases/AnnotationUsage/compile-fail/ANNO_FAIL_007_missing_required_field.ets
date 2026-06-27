@interface AnnoFail007Preamble {
  authorName: string
  revision: number = 1
}

// @expect-error: All annotation fields without default values must be listed.
@AnnoFail007Preamble()
class AnnoFail007Class {}

