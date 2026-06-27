@Retention("SOURCE")
@interface AnnoPass006Source {
  name: string = ""
}

@Retention({policy: "BYTECODE"})
@interface AnnoPass006Bytecode {}

@Retention({policy: "RUNTIME"})
@interface AnnoPass006Runtime {}

@AnnoPass006Source({name: "s"})
@AnnoPass006Bytecode
@AnnoPass006Runtime
class AnnoPass006Class {}

function main(): void {
  arktest.assertTrue(new AnnoPass006Class() instanceof AnnoPass006Class)
}

