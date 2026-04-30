// Expected runtime:
// ready
// ready
enum ReadyState: string {
  Ready = "ready",
  Done = "done"
}

let state: ReadyState = ReadyState.Ready
console.info(state.toString())
console.info(state.valueOf().toString())

