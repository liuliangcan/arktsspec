# Static Initialization Block Test Mindmap

```text
Static Initialization Block
|-- Positive
|   |-- initialize static field
|   |-- initialize static readonly field
|   |-- call same-class static method
|   |-- access same-class private static field and method
|   |-- appear between fields and methods
|   `-- superclass and subclass each have one static block
|-- Runtime
|   |-- block effect visible through class-qualified static field access
|   |-- block is not inherited by subclass
|   |-- static field initializer order
|   |-- base static block before child static block
|   |-- first class access triggers static block
|   `-- cross-module import plus ark_link
|-- Negative
|   |-- same class declares multiple static blocks
|   |-- this in static block
|   |-- super in static block
|   |-- unqualified instance field access
|   |-- unqualified instance method access
|   |-- return value in static block
|   `-- readonly static reassignment after initialization
`-- Known Issues
    `-- bare return in static block compiles
```
