class A_23 { x: number = 0 }
class B_23 { y: string = "" }
function main(): void {
  let obj: A_23 | number = { x: 1 }
  arktest.assertTrue((obj as A_23).x == 1)
}
