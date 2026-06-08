let called_142: boolean = false

class Service_142 {
  run(v: number): number {
    return v
  }
}

function arg_142(): number {
  called_142 = true
  return 1
}

function main(): void {
  let s: Service_142 | null = null
  let result = s?.run(arg_142())
  arktest.assertTrue(result == undefined)
  arktest.assertTrue(!called_142)
}
