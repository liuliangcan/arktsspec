interface ObjThisLambdaPass005Pair {
  left: int
  right: int
  sum(): int
}

function main(): void {
  const pair: ObjThisLambdaPass005Pair = {
    left: 20,
    right: 25,
    sum() {
      return this.left + this.right
    },
  }

  arktest.assertEQ(pair.sum(), 45)
}

