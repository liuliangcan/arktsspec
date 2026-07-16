export class StaticBlockLinkExport {
  static value: int = 0

  static {
    StaticBlockLinkExport.value = 88
  }

  static getValue(): int {
    return StaticBlockLinkExport.value
  }
}
