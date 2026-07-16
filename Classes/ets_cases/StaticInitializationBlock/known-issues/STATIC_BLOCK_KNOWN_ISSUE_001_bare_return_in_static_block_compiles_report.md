# STATIC_BLOCK_KNOWN_ISSUE_001 bare return in static block compiles

## Summary

A bare `return` statement inside a class static initialization block currently compiles successfully.

## Spec Basis

- `spec/classes.md`, `Class Members`: constructors and static block are not members and are not inherited.
- `spec/statements.md`, `return Statements`: a `return` statement terminates execution of a current function, method, constructor, or lambda.

Static initialization block is not listed as a valid return statement context.

## Reproduction

```ts
class StaticBlockKnownIssue001 {
  static value: int = 0

  static {
    StaticBlockKnownIssue001.value = 1
    return
  }
}

function main(): void {
  arktest.assertEQ(StaticBlockKnownIssue001.value, 1)
}
```

## Expected Result

Compile-time error: `return` should not be allowed in a static initialization block.

## Actual Result

`es2panda` compiles successfully.

## Boundary Confirmation

`return 1` inside a static initialization block is rejected with:

```text
Syntax error ESY0287: Unexpected return value.
```

This means the current implementation rejects return values but allows a bare return.

## Impact

- Static block control-flow checking is inconsistent with the return statement context rule.
- A static block can exit early, potentially skipping following initialization statements inside the same block.
