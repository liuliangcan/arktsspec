// @expect-error: No matching call signature for bar(Int)
class Base {}

function bar<T extends Base>(p: number): void {}

bar(1)
