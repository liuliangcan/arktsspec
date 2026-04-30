// Expected runtime:
// oNe
// oNe
enum DuplicateValueEnum {
  One = 1,
  one = 1,
  oNe = 1
}

let member = DuplicateValueEnum.fromValue(1)
console.info(member.getName())
console.info(DuplicateValueEnum[member])

