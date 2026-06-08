export declare const SDK_VERSION: string
export declare let mutableCount: int

export declare function buildName(prefix: string, id: int): string

export declare class DeclaredUser {
  name: string
  constructor(name: string)
  greet(prefix: string): string
  static create(name: string): DeclaredUser
}
