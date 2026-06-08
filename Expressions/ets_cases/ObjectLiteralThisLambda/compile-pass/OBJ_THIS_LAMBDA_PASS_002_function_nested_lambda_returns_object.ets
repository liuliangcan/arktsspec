interface ObjThisLambdaPass002Box {
  value: int
  read(): int
}

function createBoxFactory(seed: int): () => ObjThisLambdaPass002Box {
  return () => {
    const box: ObjThisLambdaPass002Box = {
      value: seed,
      read() {
        return this.value
      },
    }
    return box
  }
}

function main(): void {
  let factory: () => ObjThisLambdaPass002Box = createBoxFactory(22)
  let box: ObjThisLambdaPass002Box = factory()
  arktest.assertEQ(box.read(), 22)
}

