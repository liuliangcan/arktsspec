// @expect-error: Type parameter 'R' has circular constraint dependency.
class Loop<T extends R, R extends T | undefined> {}
