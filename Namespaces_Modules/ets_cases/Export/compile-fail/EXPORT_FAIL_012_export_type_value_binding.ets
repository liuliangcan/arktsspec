let exportFail012Value: int = 12

// KNOWN_ISSUE: spec expects a compile-time error when export type refers to a value declaration, but current WSL compiler passes.
// @expect-error: export type binding must refer to a type, not a value declaration.
export type { exportFail012Value }
