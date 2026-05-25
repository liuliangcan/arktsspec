export class ExportPass001Class {
  value(): int {
    return 1
  }
}

export interface ExportPass001Interface {
  value(): int
}

export function exportPass001Function(): int {
  return 2
}

export let exportPass001Value: int = 3
export const exportPass001Const: int = 4
export type ExportPass001Alias = ExportPass001Class
