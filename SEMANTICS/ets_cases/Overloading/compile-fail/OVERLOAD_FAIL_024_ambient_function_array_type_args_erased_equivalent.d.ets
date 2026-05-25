export declare function overloadFail024Value(p: Array<string>): string

// KNOWN_ISSUE: spec expects a compile-time error because ambient overload function declarations follow ordinary overload-equivalence semantics, but current WSL compiler only reports warning W0022 and passes.
export declare function overloadFail024Value(p: Array<int>): int
