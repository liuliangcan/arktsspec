interface ObjThisLambdaFail002Action {
  read: () => int
}

function makeAction(): ObjThisLambdaFail002Action {
  const action: ObjThisLambdaFail002Action = {
    read: (): int => {
      // @expect-error: ESE0087 Property 'value' does not exist on type 'ObjThisLambdaFail002Action'
      return this.value
    },
  }
  return action
}
