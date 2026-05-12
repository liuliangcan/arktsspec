// @expect-error: Type parameter 'R' has circular constraint dependency.
class D<T extends R, R extends T> {}
