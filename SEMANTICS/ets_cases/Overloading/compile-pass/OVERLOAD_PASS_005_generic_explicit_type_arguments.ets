function overloadPass005One<T>(p: T): string {
  return 'one'
}

function overloadPass005Two<T, U = string>(p: T, q: U): string {
  return 'two'
}

function overloadPass005Three<T, U = string, V = int>(p: T, q: U, r: V): string {
  return 'three'
}

overload overloadPass005Pick { overloadPass005One, overloadPass005Two, overloadPass005Three }

function main(): void {
  arktest.assertEQ(overloadPass005Pick<int>(1), 'one')
  arktest.assertEQ(overloadPass005Pick<int, string>(1, 'a'), 'two')
  arktest.assertEQ(overloadPass005Pick<int, string, int>(1, 'a', 3), 'three')
}
