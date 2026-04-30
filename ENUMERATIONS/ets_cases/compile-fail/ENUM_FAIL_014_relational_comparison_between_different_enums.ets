// Expected: compile fail
enum Direction {
  Left,
  Right
}

enum State {
  Idle,
  Running
}

let invalidOrder: boolean = Direction.Left < State.Running
