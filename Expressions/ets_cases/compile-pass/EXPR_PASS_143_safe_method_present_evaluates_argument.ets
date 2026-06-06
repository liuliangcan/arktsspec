let called_143: boolean = false

class Service_143 {
  run(v: number): number {
    return v + 1
  }
}

function arg_143(): number {
  called_143 = true
  return 1
}

function main(): void {
  let s: Service_143 | null = new Service_143()
  let result = s?.run(arg_143())
  arktest.assertTrue(result == 2)
  arktest.assertTrue(called_143)
}
