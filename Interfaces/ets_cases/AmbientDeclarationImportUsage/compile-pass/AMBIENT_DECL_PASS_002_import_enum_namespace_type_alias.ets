import {
  AmbientColor,
  NamePair,
  AmbientTools
} from './AMBIENT_DECL_PASS_002_declare.d.ets'

function useColor(color: AmbientColor): AmbientColor {
  return color
}

function main(): void {
  let color: AmbientColor = useColor(AmbientColor.Red)
  let pair: NamePair = ['left', 'right']
  let named: AmbientTools.Named = { name: AmbientTools.label }
  let values: AmbientTools.IntList = [1, 2, 3]
  let joined: string = AmbientTools.join(pair[0], pair[1])

  arktest.assertTrue(color == AmbientColor.Red)
  arktest.assertTrue(named.name.length >= 0)
  arktest.assertTrue(values.length == 3)
  arktest.assertTrue(joined.length >= 0)
}
