# ArkTS Static Type-Safe Field Inheritance Run Report

## Environment

- Date: 2026-06-09
- Windows source: `C:\Users\Administrator\Desktop\arkts-spec\Classes\ets_cases\TypeSafeFieldInheritance`
- WSL target: `/home/xhl/arkcompiler/test/type_safe_field_inheritance_cases`
- Runner: `/home/xhl/arkcompiler/test/run.sh`
- Script: `Classes/run_type_safe_field_inheritance_cases_wsl.sh`
- Traceability matrix: `Type_Safe_Field_Inheritance_Traceability_Matrix.md`

## Summary

| Group | Total | Expected | Actual | Match |
|---|---:|---|---|---:|
| compile-pass | 28 | success | success | 28 |
| compile-fail | 33 | failure | failure | 33 |
| runtime | 6 | success | success | 6 |
| Total | 67 | - | - | 67 |

Result: all stable cases matched expectations. `known-issues/` cases are excluded from the stable regression summary and tracked separately.

## Runtime Guard Results

| Case | Focus | Result |
|---|---|---|
| `FIELD_INHERIT_RT_001_base_and_derived_read_consistency.ets` | Base and derived references read the overridden field value consistently | PASS |
| `FIELD_INHERIT_RT_002_write_through_base_reference.ets` | Write through base reference and read through derived reference | PASS |
| `FIELD_INHERIT_RT_003_interface_reference_consistency.ets` | Interface reference and derived reference observe the same field value | PASS |
| `FIELD_INHERIT_RT_004_initializer_order_final_value.ets` | Base and derived field initializers execute, final value is derived initializer result | PASS |
| `FIELD_INHERIT_RT_005_cast_reference_consistency.ets` | Base, derived, and interface references remain consistent after cast and write | PASS |
| `FIELD_INHERIT_RT_006_grandchild_overrides_root_field.ets` | Grandchild override of root field is visible through root reference | PASS |

## Negative Case Error Codes

| Case | Main actual diagnostic |
|---|---|
| `FIELD_INHERIT_FAIL_001_different_type.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_002_override_no_super_field.ets` | `ESE49702: The 'override' modifier is invalid here because the base class does not declare this member` |
| `FIELD_INHERIT_FAIL_003_static_override_instance_field.ets` | `ESE225047: Static field field cannot override base field`; `ESY69198: Not allowed to contain the modifier 'static' along with the modifier 'override'` |
| `FIELD_INHERIT_FAIL_004_public_overrides_protected.ets` | `ESE1600001: Access modifier ... must be the same` |
| `FIELD_INHERIT_FAIL_005_protected_overrides_public.ets` | `ESE1600001: Access modifier ... must be the same` |
| `FIELD_INHERIT_FAIL_006_writable_to_readonly.ets` | `ESE1484256: field field has readonly modifier` |
| `FIELD_INHERIT_FAIL_007_no_explicit_initialization.ets` | `ESE1049305: An overridden field 'field' must be initialized explicitly` |
| `FIELD_INHERIT_FAIL_008_getter_overrides_field.ets` | `ESE45073: property ... overridden ... as an accessor` |
| `FIELD_INHERIT_FAIL_009_field_overrides_accessor.ets` | `ESE129829: accessor ... overridden ... as an instance property` |
| `FIELD_INHERIT_FAIL_010_interface_property_type_mismatch.ets` | `ESE0136: Method field(field: String): undefined ... not overriding any method` |
| `FIELD_INHERIT_FAIL_011_multi_interface_property_type_conflict.ets` | `ESE985118: Class member field with type Int ... cannot implement field with type String property` |
| `FIELD_INHERIT_FAIL_012_generic_wrong_type_parameter.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_013_union_narrowing_not_same_type.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_014_optional_to_required_not_same_type.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_015_private_base_field_inaccessible.ets` | `ESE0293: Property field is not visible here` |
| `FIELD_INHERIT_FAIL_016_field_method_same_name.ets` | `ESE0351: Variable 'field' has already been declared` |
| `FIELD_INHERIT_FAIL_017_static_field_not_inherited_by_child_name.ets` | `ESE854298: Class static member field must be accessed with the class name ... qualification only` |
| `FIELD_INHERIT_FAIL_018_writable_interface_readonly_field.ets` | `ESE0215: declaration type ... is not compatible`; `ESE0337: property 'field' must have a setter` |
| `FIELD_INHERIT_FAIL_019_readonly_interface_write_forbidden.ets` | `ESE0209: Cannot assign to this property because it is readonly` |
| `FIELD_INHERIT_FAIL_020_getter_only_interface_write_forbidden.ets` | `ESE0209: Cannot assign to this property because it is readonly` |
| `FIELD_INHERIT_FAIL_021_setter_only_interface_read_forbidden.ets` | `ESE0211: Cannot read from this property because it is writeonly` |
| `FIELD_INHERIT_FAIL_022_accessor_pair_type_mismatch_field_impl.ets` | `ESE0319: Type 'Int' is not compatible with type 'String' at property 'field'` |
| `FIELD_INHERIT_FAIL_025_number_vs_nullable.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_026_nullable_vs_undefined_union.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_027_literal_to_base_type.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_028_base_type_to_literal_type.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_029_array_element_type_mismatch.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_030_tuple_length_mismatch.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_031_generic_instance_type_mismatch.ets` | `ESE52491: overriding type is not compatible with the base type` |
| `FIELD_INHERIT_FAIL_034_base_field_child_implements_conflicting_interface.ets` | `ESE985118: class member cannot implement incompatible interface property` |
| `FIELD_INHERIT_FAIL_035_field_overrides_getter_only_accessor.ets` | `ESE129829: accessor overridden as an instance property` |
| `FIELD_INHERIT_FAIL_036_field_overrides_setter_only_accessor.ets` | `ESE129829: accessor overridden as an instance property` |
| `FIELD_INHERIT_FAIL_037_accessor_overrides_field_multilevel.ets` | `ESE45073: inherited property overridden as an accessor` |

## Adjusted Boundary Expectations

The following boundary cases were initially considered negative, but WSL validation and spec review show they are valid positive cases:

- Late-init field and normal field with the same declared type can override each other because late-init fields behave as `T` for access.
- A superclass static field and a subclass instance field with the same name are valid because superclass static members are not inherited as instance members.
- A superclass instance field and a subclass static field with the same name are valid when no `override` modifier is used; they belong to different static/instance member spaces.

## Conclusion

The generated cases cover the type-safe field inheritance model across direct inheritance, explicit and implicit field override, interface property implementation, readonly/getter-only/setter-only/optional interface properties, generic substitution, optional and union exact type matching, nullish/literal/array/tuple/generic-instance exact type boundaries, accessor conflicts, readonly constraints, static and instance name boundaries, late-init field boundaries, multilevel inheritance, cast-based access, and polymorphic read/write consistency.

All 67 stable cases matched the current expected results in WSL validation. Known issue cases remain outside the stable groups for developer feedback and follow-up validation.
