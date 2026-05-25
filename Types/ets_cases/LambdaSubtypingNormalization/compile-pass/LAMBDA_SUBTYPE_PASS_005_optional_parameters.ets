function main(): void {
  let f: (p?: int, q?: string) => int = (): int => 5
  let g: (p?: int, q?: string) => int = (p?: int): int => {
    if (p == undefined) {
      return 6
    }
    return p
  }

  arktest.assertEQ(f(), 5)
  arktest.assertEQ(g(), 6)
  arktest.assertEQ(g(7), 7)
}
