enum EmptyEnum {}

function main(): void {
  let typeOnly: EmptyEnum | null = null
  arktest.assertTrue(typeOnly == null)
}