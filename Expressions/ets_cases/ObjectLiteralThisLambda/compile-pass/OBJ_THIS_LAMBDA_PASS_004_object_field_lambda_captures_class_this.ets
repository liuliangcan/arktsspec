interface ObjThisLambdaPass004Action {
  read: () => int
}

class ObjThisLambdaPass004Owner {
  value: int = 44

  makeAction(): ObjThisLambdaPass004Action {
    const action: ObjThisLambdaPass004Action = {
      read: (): int => {
        return this.value
      },
    }
    return action
  }
}

function main(): void {
  let action: ObjThisLambdaPass004Action = new ObjThisLambdaPass004Owner().makeAction()
  arktest.assertEQ(action.read(), 44)
}

