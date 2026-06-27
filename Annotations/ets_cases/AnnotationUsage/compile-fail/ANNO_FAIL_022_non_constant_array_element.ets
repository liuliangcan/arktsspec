@interface AnnoFail022Array {
  names: string[]
}

let annoFail022Name: string = "dynamic"

// @expect-error: Array annotation field elements must be constant expressions.
@AnnoFail022Array({names: [annoFail022Name]})
class AnnoFail022Class {}
