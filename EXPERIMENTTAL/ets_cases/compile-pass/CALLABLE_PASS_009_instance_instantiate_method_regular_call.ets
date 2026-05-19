class CallablePass009 {
  $_instantiate(): int {
    return 9
  }
}

function main(): void {
  let x = new CallablePass009()
  arktest.assertTrue(x.$_instantiate() == 9)
}
