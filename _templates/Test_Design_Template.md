# <Feature Name> Test Design

## Spec Version

- Spec version: `<ArkTS Specification Release / commit / document date>`
- Spec source: `<local spec path or document path>`
- Toolchain version: `<es2panda/ark commit or build path>`

## Spec Basis

| Rule ID | Spec File / Chapter | Rule Summary | Notes |
|---|---|---|---|
| R-001 | `<spec/path.md#chapter>` | `<short rule summary>` | `<cross-reference or exception>` |

## Scope

### In Scope

- `<positive rule>`
- `<negative rule>`
- `<runtime behavior>`

### Out of Scope

- `<unsupported feature or deferred scenario>`

## Test Points

| Test Point ID | Scenario | Expected | Priority |
|---|---|---|---|
| TP-001 | `<scenario>` | `compile-pass / compile-fail / runtime` | `P0/P1/P2` |

## Case List

| Case | Test Point ID | Expected | Spec Rule ID | Status |
|---|---|---|---|---|
| `<CASE_NAME>.ets` | TP-001 | `<expected>` | R-001 | `new / verified / known issue` |

## Cross-Chapter Check

| Topic | Primary Chapter | Related Chapter | Check Result |
|---|---|---|---|
| `<topic>` | `<primary>` | `<related>` | `<consistent / conflict / exception>` |

## Risk Notes

- `<potential spec ambiguity>`
- `<implementation behavior that needs actual verification>`
