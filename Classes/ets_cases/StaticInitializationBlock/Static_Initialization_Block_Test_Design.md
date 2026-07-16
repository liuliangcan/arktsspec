# Static Initialization Block Test Design

## Spec Basis

- `spec/classes.md`, `Class Members`: a class can contain fields, methods, accessors, constructors, method overloads, and a single static initialization block.
- `spec/classes.md`, `Class Members`: constructors and static block are not members and are not inherited.
- `spec/classes.md`, `Field Initializers`: a static field can be initialized by a static initialization block.

## Test Points

| ID | Test Point | Expected |
|---|---|---|
| SIB-001 | Static block initializes static fields | Compile and run pass |
| SIB-002 | Static block appears between class members | Compile and run pass |
| SIB-003 | Static block can call same-class static method and assign readonly static field during initialization | Compile and run pass |
| SIB-004 | Static block is not inherited by subclass | Compile and run pass |
| SIB-005 | A class cannot declare more than one static block | Compile fail |
| SIB-006 | Static block can access private static fields and methods of the same class | Compile and run pass |
| SIB-007 | A superclass and subclass can each declare one static block | Compile and run pass |
| SIB-008 | Static field initializers and static block initialization order | Runtime pass |
| SIB-009 | Accessing a child class triggers base static block before child static block | Runtime pass |
| SIB-010 | Static block executes on first class access | Runtime pass |
| SIB-011 | `this` is not allowed in a static block | Compile fail |
| SIB-012 | Unqualified instance field or method access is not allowed in a static block | Compile fail |
| SIB-013 | `super` is not allowed in a static block | Compile fail |
| SIB-014 | A return value is not allowed in a static block | Compile fail |
| SIB-015 | A readonly static field initialized in a static block cannot be reassigned later | Compile fail |
| SIB-016 | Exported class static block works through import and ark_link | Compile/link/run pass |
| SIB-017 | Bare `return` in a static block should be rejected | Known issue |

## Boundary Notes

- Static block is not a class member, so it cannot be called or inherited as a method.
- Static members of a superclass are not inherited; static block execution must not create fallback access through subclass names.
- Each class can have at most one static initialization block, but a superclass and subclass can each declare their own static block.
- Current WSL verification shows static field initializers are evaluated before the static block as a group. A field declared after the static block can still have its initializer value before the static block updates other fields.
- Current implementation rejects `return 1` in a static block, but accepts a bare `return`; this is kept as a known issue because `return` statements are specified for function, method, constructor, or lambda contexts.
