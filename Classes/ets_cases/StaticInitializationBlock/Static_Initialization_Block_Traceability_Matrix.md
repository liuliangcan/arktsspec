# Static Initialization Block Traceability Matrix

| Test Point ID | Spec Rule ID | Case | Expected | Actual | Status | Issue |
|---|---|---|---|---|---|---|
| SIB-001 | R-CLASS-MEMBER-STATIC-BLOCK | `STATIC_BLOCK_PASS_001_static_field_initialized_by_block.ets` | Compile/run pass | Pass | PASS | |
| SIB-002 | R-CLASS-MEMBER-STATIC-BLOCK | `STATIC_BLOCK_PASS_002_block_between_members.ets` | Compile/run pass | Pass | PASS | |
| SIB-003 | R-FIELD-INIT-STATIC-BLOCK | `STATIC_BLOCK_PASS_003_call_static_method_in_block.ets` | Compile/run pass | Pass | PASS | |
| SIB-004 | R-STATIC-BLOCK-NOT-MEMBER | `STATIC_BLOCK_RUN_001_not_inherited_by_subclass.ets` | Compile/run pass | Pass | PASS | |
| SIB-004 | R-STATIC-BLOCK-NOT-MEMBER | `STATIC_BLOCK_RUN_002_class_qualified_access_only.ets` | Compile/run pass | Pass | PASS | |
| SIB-005 | R-SINGLE-STATIC-BLOCK | `STATIC_BLOCK_FAIL_001_multiple_static_blocks.ets` | Compile fail | Fail with ESY0034 | PASS | |
| SIB-006 | R-STATIC-CONTEXT | `STATIC_BLOCK_PASS_004_private_static_access_in_block.ets` | Compile/run pass | Pass | PASS | |
| SIB-007 | R-SINGLE-STATIC-BLOCK | `STATIC_BLOCK_PASS_005_each_class_has_one_static_block_in_inheritance.ets` | Compile/run pass | Pass | PASS | |
| SIB-008 | R-FIELD-INIT-STATIC-BLOCK | `STATIC_BLOCK_RUN_003_static_field_initializer_order.ets` | Runtime pass | Pass | PASS | |
| SIB-009 | R-CLASS-INITIALIZATION | `STATIC_BLOCK_RUN_004_base_before_child_initialization_order.ets` | Runtime pass | Pass | PASS | |
| SIB-010 | R-CLASS-INITIALIZATION | `STATIC_BLOCK_RUN_005_trigger_on_first_class_access.ets` | Runtime pass | Pass | PASS | |
| SIB-011 | R-STATIC-CONTEXT | `STATIC_BLOCK_FAIL_002_use_this_in_static_block.ets` | Compile fail | Fail with ESE0202 | PASS | |
| SIB-012 | R-STATIC-CONTEXT | `STATIC_BLOCK_FAIL_003_use_instance_field_in_static_block.ets` | Compile fail | Fail with ESE0143 | PASS | |
| SIB-012 | R-STATIC-CONTEXT | `STATIC_BLOCK_FAIL_004_use_instance_method_in_static_block.ets` | Compile fail | Fail with ESE0143 | PASS | |
| SIB-013 | R-STATIC-CONTEXT | `STATIC_BLOCK_FAIL_006_super_in_static_block.ets` | Compile fail | Fail with ESE0202 | PASS | |
| SIB-014 | R-RETURN-CONTEXT | `STATIC_BLOCK_FAIL_005_return_value_in_static_block.ets` | Compile fail | Fail with ESY0287 | PASS | |
| SIB-015 | R-READONLY-FIELD | `STATIC_BLOCK_FAIL_007_reassign_readonly_static_after_block.ets` | Compile fail | Fail with ESE4002 | PASS | |
| SIB-016 | R-MODULE-LINK | `STATIC_BLOCK_LINK_001_export_class_static_block_import_use.ets` | Compile/link/run pass | Pass | PASS | |
| SIB-017 | R-RETURN-CONTEXT | `STATIC_BLOCK_KNOWN_ISSUE_001_bare_return_in_static_block_compiles.ets` | Compile fail | Compile pass | KNOWN_ISSUE | STATIC_BLOCK_KNOWN_ISSUE_001 |

## Rule IDs

- `R-CLASS-MEMBER-STATIC-BLOCK`: class body can contain a single static initialization block.
- `R-SINGLE-STATIC-BLOCK`: only one static block is allowed in one class.
- `R-STATIC-BLOCK-NOT-MEMBER`: constructors and static block are not members and are not inherited.
- `R-FIELD-INIT-STATIC-BLOCK`: static field can be initialized by a static initialization block.
- `R-STATIC-CONTEXT`: `this` and `super` are not valid in static context; instance members require an instance.
- `R-READONLY-FIELD`: readonly field cannot be reassigned after initialization.
- `R-RETURN-CONTEXT`: return statement belongs to function, method, constructor, or lambda context.
- `R-MODULE-LINK`: import/export scenarios require cross-module compile/link/run verification.
