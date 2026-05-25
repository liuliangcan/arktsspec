export declare function ambientConstPass003Function(p: int): int

export declare class AmbientConstPass003Class {
  static version: int
  field: string
  constructor(value: string)
  method(p: int): string
}

export declare interface AmbientConstPass003Interface {
  default defaultMethod(): int
  requiredMethod(p: string): string
}

export declare enum AmbientConstPass003Color {
  Red,
  Green,
  Blue
}

export declare namespace AmbientConstPass003NS {
  const value: int
  let text: string
  function work(p: int): int
  class Inner {
    field: int
    method(): string
  }
  interface InnerInterface {
    run(): void
  }
  enum InnerEnum {
    A,
    B
  }
}
