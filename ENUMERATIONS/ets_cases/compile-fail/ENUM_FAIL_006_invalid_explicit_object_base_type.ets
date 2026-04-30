// Expected: compile fail
enum InvalidObjectBaseEnum: Object {
  A = new Object()
}
