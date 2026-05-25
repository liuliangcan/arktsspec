export declare function overloadPass011String(p: string): string
export declare function overloadPass011Int(p: int): int
export declare overload overloadPass011Value { overloadPass011String, overloadPass011Int }

export declare class OverloadPass011Class {
  readString(p: string): string
  readInt(p: int): int
  overload read { readString, readInt }
}
