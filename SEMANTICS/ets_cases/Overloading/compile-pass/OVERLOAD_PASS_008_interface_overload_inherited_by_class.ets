interface OverloadPass008I {
  readInt(p: int): string
  readString(p: string): string
  overload read { readInt, readString }
}

class OverloadPass008Impl implements OverloadPass008I {
  readInt(p: int): string {
    return 'int:' + p.toString()
  }

  readString(p: string): string {
    return 'string:' + p
  }
}

function main(): void {
  let v: OverloadPass008I = new OverloadPass008Impl()
  arktest.assertEQ(v.read(8), 'int:8')
  arktest.assertEQ(v.read('ark'), 'string:ark')
}
