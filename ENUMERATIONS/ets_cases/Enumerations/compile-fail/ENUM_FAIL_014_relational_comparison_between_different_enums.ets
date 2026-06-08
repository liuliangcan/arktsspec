// @expect-error: Bad operand type, the types of the operands must be numeric, same enumeration, or boolean type.
enum Direction {
  Left,
  Right
}

enum State {
  Idle,
  Running
}

let invalidOrder: boolean = Direction.Left < State.Running
