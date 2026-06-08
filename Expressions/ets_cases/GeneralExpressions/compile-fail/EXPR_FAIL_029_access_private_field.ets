// @expect-error: private field is not accessible
class Private_29 {
  private secret: number = 42
}
let p = new Private_29()
let s = p.secret
