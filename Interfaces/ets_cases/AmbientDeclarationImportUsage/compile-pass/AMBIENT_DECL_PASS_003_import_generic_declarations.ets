import {
  AmbientGenericBox,
  AmbientGenericHolder,
  identity,
  makeHolder
} from './AMBIENT_DECL_PASS_003_declare.d.ets'

function main(): void {
  let intValue: int = identity<int>(1)
  let stringValue: string = identity<string>('ark')
  let box: AmbientGenericBox<string> = makeHolder<string>(stringValue)
  let holder: AmbientGenericHolder<int> = new AmbientGenericHolder<int>(intValue)

  arktest.assertTrue(box.getValue().length >= 0)
  arktest.assertTrue(holder.getValue() == 1)
}
