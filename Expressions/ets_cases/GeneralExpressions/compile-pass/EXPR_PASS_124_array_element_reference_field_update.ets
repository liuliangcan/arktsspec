class Box_124 {
  value: number = 0
}

function main(): void {
  let boxes: Box_124[] = [new Box_124()]
  boxes[0].value = 7
  arktest.assertTrue(boxes[0].value == 7)
}
