class OverloadPass016Box<T> {
  foo(p: T): string {
    return 'generic'
  }

  foo(p: int): string {
    return 'plain'
  }

  bar(p: int): string {
    return 'plain'
  }

  bar(p: T): string {
    return 'generic'
  }
}

function main(): void {
  let box: OverloadPass016Box<int> = new OverloadPass016Box<int>()
  arktest.assertEQ(box.foo(16), 'generic')
  arktest.assertEQ(box.bar(16), 'plain')
}
