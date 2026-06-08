interface ObjThisLambdaPass001Pair<T1, T2> {
  value1: T1
  value2: T2
  getValue1(): T1
  getValue2(): T2
}

function main(): void {
  let func1 = () => {
    const numberStringPair: ObjThisLambdaPass001Pair<number, string> = {
      value1: 42,
      value2: 'Hello',
      getValue1() {
        return this.value1
      },
      getValue2() {
        return this.value2
      },
    }

    arktest.assertEQ(numberStringPair.getValue1(), 42)
    arktest.assertEQ(numberStringPair.getValue2(), 'Hello')
  }

  func1()
}

