class Address_141 {
  city: string = "Paris"
}

class User_141 {
  address?: Address_141
}

function main(): void {
  let u: User_141 | null = null
  let missing = u?.address?.city
  arktest.assertTrue(missing == undefined)

  let present = new User_141()
  present.address = new Address_141()
  let city = present?.address?.city
  arktest.assertTrue(city == "Paris")
}
