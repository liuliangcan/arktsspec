export let exportTypePass001Value: int = 1
export const exportTypePass001Text: string = 'ark'

function main(): void {
  arktest.assertEQ(exportTypePass001Value, 1)
  arktest.assertEQ(exportTypePass001Text, 'ark')
}
