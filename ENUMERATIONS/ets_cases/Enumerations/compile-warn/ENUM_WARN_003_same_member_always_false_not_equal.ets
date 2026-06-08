// Expected: compile pass with warning
enum EnumWarnAlwaysFalse {
  A,
  B
}

let alwaysFalse: boolean = EnumWarnAlwaysFalse.A != EnumWarnAlwaysFalse.A
console.info(`${alwaysFalse}`)
