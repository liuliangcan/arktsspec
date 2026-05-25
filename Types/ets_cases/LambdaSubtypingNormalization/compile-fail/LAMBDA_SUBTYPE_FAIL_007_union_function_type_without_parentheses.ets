// @expect-error: ESY113981 Using '() => string | int' function type notation in a union causes ambiguity.
type LambdaSubFail007Union = string | () => string | int
