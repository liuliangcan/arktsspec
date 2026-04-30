// Expected runtime:
// ready
enum StringState: string {
  Ready = "ready",
  Running = "running"
}

let value: string = StringState.Ready
console.info(value)
