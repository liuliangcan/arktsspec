// Expected: compile pass with warning
enum EnumWarnAlwaysTrue {
  A,
  B
}

let alwaysTrue: boolean = EnumWarnAlwaysTrue.A == EnumWarnAlwaysTrue.A
console.info(`${alwaysTrue}`)
