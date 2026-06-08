export enum ExportedColorEnum {
  Red,
  Green
}

function main(): void {
  let chosen: ExportedColorEnum = ExportedColorEnum.Red
  let raw: int = chosen
  arktest.assertTrue(raw == 0)
}