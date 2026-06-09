# ArkTS Static Type-Safe Field Inheritance Mindmap

```text
TypeSafeFieldInheritance
|-- Field Inheritance
|   |-- public field inherited
|   |-- protected field inherited
|   |-- private field inherited but inaccessible
|-- Field Override
|   |-- same name
|   |-- same type
|   |-- same access modifier
|   |-- explicit override optional
|   |-- explicit initialization required
|-- Field Type Safety
|   |-- Object vs string mismatch
|   |-- number vs int mismatch
|   |-- union exact type required
|   |-- nullish exact type required
|   |-- literal exact type required
|   |-- array element exact type required
|   |-- tuple length and element exact type required
|   |-- generic instance exact type required
|   |-- optional exact type required
|   |-- late-init same declared type boundary
|   |-- literal/base type mismatch
|-- Interface Property Implementation
|   |-- field implements property
|   |-- inherited field implementation
|   |-- multi-interface same property type
|   |-- multi-interface different property type
|   |-- readonly property implemented by writable field
|   |-- readonly property implemented by readonly field
|   |-- getter-only property implemented by field
|   |-- setter-only property implemented by field
|   |-- optional property default implementation
|   |-- optional property field implementation
|-- Accessor Conflict
|   |-- field cannot override getter
|   |-- field cannot override setter
|   |-- getter/setter cannot override field
|   |-- interface property form is preserved
|-- Static Boundary
|   |-- static field not an instance field
|   |-- static override forbidden
|   |-- inherited static access must be explicitly qualified
|   |-- superclass static and subclass instance same name
|   |-- superclass instance and subclass static same name
|-- Abstract Field Boundary
|   |-- exported abstract class declares abstract field
|   |-- concrete subclass implements abstract field
|   |-- subclass instance reads and writes implemented field
|   |-- missing implementation in non-abstract subclass is tracked as known issue
|-- Generic Boundary
|   |-- B<T>.field overridden by D<U> extends B<U>
|   |-- wrong type parameter rejected
|-- Runtime Consistency
|   |-- derived reference read
|   |-- base reference read
|   |-- interface reference read
|   |-- write through base reference
|   |-- write through interface reference
|   |-- cast reference consistency
|   |-- grandchild override through root reference
|   |-- initialization order
```
