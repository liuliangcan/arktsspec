export declare enum AmbientColor {
  Red,
  Green,
  Blue
}

export type NamePair = [string, string]

export declare namespace AmbientTools {
  export const label: string
  export function join(left: string, right: string): string
  export interface Named {
    name: string
  }
  export type IntList = int[]
}
