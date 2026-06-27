@interface AnnoFail018Invalid {
  // @expect-error: Any/Object/function/tuple/union/nullish types are not valid annotation field types.
  anyField: Any
  objField: Object
  funcField: () => void
  tupleField: [int, string]
  unionField: int | string
  nullishField: string | undefined
}
