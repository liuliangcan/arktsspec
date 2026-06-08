interface ObjThisLambdaFail001Action {
  read: () => int
}

const action: ObjThisLambdaFail001Action = {
  read: (): int => {
    // @expect-error: ESE0087 Property 'value' does not exist on type 'ObjThisLambdaFail001Action'
    return this.value
  },
}
