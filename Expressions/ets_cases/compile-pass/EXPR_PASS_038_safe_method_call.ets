class Service_38 {
  getData(): string {
    return "data"
  }
}
function main(): void {
  let s: Service_38 | null = null
  let data = s?.getData()
  arktest.assertTrue(data == undefined)
  let s2 = new Service_38()
  let data2 = s2?.getData()
  arktest.assertTrue(data2 == "data")
}
