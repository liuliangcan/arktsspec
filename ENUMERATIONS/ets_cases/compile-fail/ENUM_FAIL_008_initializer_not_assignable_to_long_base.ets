// Expected: compile fail
enum InvalidLongInitializerEnum: long {
  A = 1,
  B = "x"
}
