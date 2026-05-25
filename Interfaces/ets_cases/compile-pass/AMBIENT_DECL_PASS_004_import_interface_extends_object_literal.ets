import { AmbientWithDefault } from './AMBIENT_DECL_PASS_004_declare.d.ets'

let item1: AmbientWithDefault = {
  id(): int {
    return 1
  },
  value(s: string): string {
    return s
  }
}

let item2: AmbientWithDefault = {
  id: (): int => {
    return 2
  },
  value: (s: string): string => {
    return s
  }
}

function main(): void {
  arktest.assertTrue(item1.id() == 1)
  arktest.assertTrue(item1.value('a') == 'a')
  arktest.assertTrue(item2.id() == 2)
  arktest.assertTrue(item2.value('b') == 'b')
}
