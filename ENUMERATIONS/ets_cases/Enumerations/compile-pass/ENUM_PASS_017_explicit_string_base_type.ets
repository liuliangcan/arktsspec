enum Status: string {
  Ready = 'ready',
  Running = 'running'
}

function main(): void {
  let s: string = Status.Ready
  arktest.assertTrue(s == 'ready')
}