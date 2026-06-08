// @expect-error: possibly null reference
class Person_31 {
  name: string = ""
}
let p: Person_31 | null = null
let name = p.name
