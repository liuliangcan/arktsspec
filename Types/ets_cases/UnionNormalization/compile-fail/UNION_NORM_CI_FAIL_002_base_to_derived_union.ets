class UnionNormCiFail002Base {}
class UnionNormCiFail002Derived1 extends UnionNormCiFail002Base {}
class UnionNormCiFail002Derived2 extends UnionNormCiFail002Base {}

type UnionNormCiFail002Union = UnionNormCiFail002Derived1 | UnionNormCiFail002Derived2

function badAssign(b: UnionNormCiFail002Base): UnionNormCiFail002Union {
  // @expect-error: ESE0091 Type 'UnionNormCiFail002Base' is not compatible with the enclosing method's return type 'UnionNormCiFail002Derived1|UnionNormCiFail002Derived2'
  return b
}
