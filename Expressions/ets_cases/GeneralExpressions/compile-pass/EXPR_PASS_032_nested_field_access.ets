class Address_32 {
  city: string = ""
}
class Person_32 {
  address: Address_32 = new Address_32()
}
function main(): void {
  let p = new Person_32()
  p.address.city = "Beijing"
  let city = p.address.city
  arktest.assertTrue(city == "Beijing")
}
