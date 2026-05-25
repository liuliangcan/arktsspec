import {
  SDK_VERSION,
  mutableCount,
  buildName,
  DeclaredUser
} from './AMBIENT_DECL_PASS_001_declare.d.ets'

function acceptString(value: string): string {
  return value
}

function acceptInt(value: int): int {
  return value
}

function main(): void {
  let version: string = acceptString(SDK_VERSION)
  let count: int = acceptInt(mutableCount)
  mutableCount = count + 1

  let name: string = buildName('ark', 1)
  let user: DeclaredUser = new DeclaredUser(name)
  let direct: string = user.greet(version)
  let created: DeclaredUser = DeclaredUser.create('runtime')
  let fieldValue: string = created.name

  version = direct + fieldValue
  arktest.assertTrue(version.length >= 0)
}
