// @expect-error: private method is not accessible
class Private_33 {
  private secret(): void {}
}
let p = new Private_33()
p.secret()
