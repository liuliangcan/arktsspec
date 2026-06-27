// @expect-error: Retention policy must be SOURCE, BYTECODE, or RUNTIME.
@Retention("CLASSFILE")
@interface AnnoFail011Invalid {}

