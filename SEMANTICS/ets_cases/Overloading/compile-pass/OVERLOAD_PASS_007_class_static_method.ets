class OverloadPass007Static {
  static overload create { fromInt, fromString }

  static fromInt(p: int): string {
    return 'int:' + p.toString()
  }

  static fromString(p: string): string {
    return 'string:' + p
  }
}

function main(): void {
  arktest.assertEQ(OverloadPass007Static.create(7), 'int:7')
  arktest.assertEQ(OverloadPass007Static.create('ark'), 'string:ark')
}
