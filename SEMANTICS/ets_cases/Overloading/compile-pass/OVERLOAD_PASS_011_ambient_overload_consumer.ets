import { overloadPass011Value, OverloadPass011Class } from './OVERLOAD_PASS_011_ambient_overload.d'

function useAmbientOverload(c: OverloadPass011Class): int {
  let a: string = overloadPass011Value('ark')
  let b: int = overloadPass011Value(11)
  let c1: string = c.read('ark')
  let c2: int = c.read(11)
  return a.length + b + c1.length + c2
}
