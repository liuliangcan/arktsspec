function main(): void {
  let f: Function = (): void => {}
  arktest.assertEQ(f.name, 'f')
}
