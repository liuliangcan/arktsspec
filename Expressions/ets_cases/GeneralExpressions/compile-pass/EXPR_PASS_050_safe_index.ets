function main(): void {
  let arr: number[] | null = null
  let val = arr?.[0]
  arktest.assertTrue(val == undefined)
  let str: string | undefined = undefined
  let ch = str?.[0]
  arktest.assertTrue(ch == undefined)
}
