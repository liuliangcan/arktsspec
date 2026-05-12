// @expect-error: Type parameter 'T' has circular constraint dependency.
class C<T extends T> {}
