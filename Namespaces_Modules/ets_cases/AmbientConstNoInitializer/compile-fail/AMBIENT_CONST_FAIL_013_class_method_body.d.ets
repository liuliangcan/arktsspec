export declare class AmbientConstFail013Class {
  // @expect-error: ESY0331 Ambient functions, constructors, and methods cannot have bodies. Ambient modules and namespaces can contain only ambient declarations.
  method(): int {
    return 13
  }
}
