declare let ambientConstFail009Value: int

// KNOWN_ISSUE: spec expects a compile-time error when top-level ambient and non-ambient declarations are mixed, but current WSL compiler passes.
function ambientConstFail009Main(): void {}
