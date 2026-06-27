enum AnnoPass002Level {
  LOW,
  HIGH
}

@interface AnnoPass002Info {
  i: int
  l: long
  n: number
  ok: boolean
  name: string
  level: AnnoPass002Level
  names: string[]
  matrix: int[][]
}

@AnnoPass002Info({
  i: 1,
  l: 2,
  n: 3,
  ok: true,
  name: "case",
  level: AnnoPass002Level.HIGH,
  names: ["a", "b"],
  matrix: [[1, 2], [3, 4]]
})
class AnnoPass002Class {}

function main(): void {
  arktest.assertTrue(new AnnoPass002Class() instanceof AnnoPass002Class)
}

