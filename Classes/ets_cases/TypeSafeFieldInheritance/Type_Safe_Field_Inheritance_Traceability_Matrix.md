# ArkTS Static Type-Safe Field Inheritance Traceability Matrix

## Scope

This matrix maps every `TypeSafeFieldInheritance` ETS case to its test point, spec focus, and expected result.

Validation summary:

| Group | Count | Expected | WSL Result |
|---|---:|---|---|
| compile-pass | 28 | compile/run success | 28 matched |
| compile-fail | 33 | compile failure | 33 matched |
| runtime | 6 | compile/run success | 6 matched |
| stable total | 67 | - | 67 matched |
| known-issues | 6 | excluded from stable validation | tracked separately |

## Compile-Pass Cases

| Case | Test Point | Spec Focus | Expected |
|---|---|---|---|
| `FIELD_INHERIT_PASS_001_public_same_type_explicit_override.ets` | Explicit field override with same public type | `Override Fields`: same-name same-type field override | PASS |
| `FIELD_INHERIT_PASS_002_public_same_type_implicit_override.ets` | Implicit field override without `override` keyword | `Override Fields`: `override` keyword is optional | PASS |
| `FIELD_INHERIT_PASS_003_protected_same_modifier.ets` | Protected field override with same modifier | access modifier equality for field override | PASS |
| `FIELD_INHERIT_PASS_004_constructor_initializes_override_field.ets` | Overridden field initialized in constructor | explicit initialization requirement | PASS |
| `FIELD_INHERIT_PASS_005_interface_property_same_field.ets` | Derived field overrides base field and implements interface property | interface property implemented by same-type field | PASS |
| `FIELD_INHERIT_PASS_006_inherited_interface_property_field.ets` | Superclass field implementation inherited by subclass | inherited interface property implementation form | PASS |
| `FIELD_INHERIT_PASS_007_readonly_same_type.ets` | Readonly field overridden by readonly same-type field | readonly field same-shape override | PASS |
| `FIELD_INHERIT_PASS_008_generic_same_substitution.ets` | Generic base field overridden after same type substitution | generic same-type field override | PASS |
| `FIELD_INHERIT_PASS_009_optional_same_type.ets` | Optional field overridden by optional same-type field | optional field exact type boundary | PASS |
| `FIELD_INHERIT_PASS_010_union_exact_same_type.ets` | Union field overridden by identical union type | exact same-type rule for union fields | PASS |
| `FIELD_INHERIT_PASS_011_multilevel_same_type.ets` | Multilevel field override with same type | superclass chain field override | PASS |
| `FIELD_INHERIT_PASS_012_multi_interface_same_property_type.ets` | One field implements same-name same-type properties from multiple interfaces | interface property type identity | PASS |
| `FIELD_INHERIT_PASS_013_readonly_interface_writable_field.ets` | Readonly interface property implemented by writable field | readonly interface property implementation variants | PASS |
| `FIELD_INHERIT_PASS_014_readonly_interface_readonly_field.ets` | Readonly interface property implemented by readonly field | readonly field implementation variant | PASS |
| `FIELD_INHERIT_PASS_015_getter_only_interface_implemented_by_field.ets` | Getter-only interface property implemented by field | generated getter for interface reference | PASS |
| `FIELD_INHERIT_PASS_016_setter_only_interface_implemented_by_field.ets` | Setter-only interface property implemented by field | generated setter for interface reference | PASS |
| `FIELD_INHERIT_PASS_017_optional_interface_default_property.ets` | Optional interface property omitted by class | optional property default implementation | PASS |
| `FIELD_INHERIT_PASS_018_optional_interface_field_implementation.ets` | Optional interface property implemented by optional field | optional property field implementation | PASS |
| `FIELD_INHERIT_PASS_019_late_init_same_type.ets` | Late-init field overridden by late-init same-type field | late-init field same declared type | PASS |
| `FIELD_INHERIT_PASS_020_nullable_exact_same_type.ets` | Nullable field overridden by identical nullable type | nullish exact type boundary | PASS |
| `FIELD_INHERIT_PASS_021_generic_instance_exact_same_type.ets` | Generic instance field overridden by identical generic instantiation | generic instance exact type | PASS |
| `FIELD_INHERIT_PASS_022_array_exact_same_type.ets` | Array field overridden by identical array type | array exact type | PASS |
| `FIELD_INHERIT_PASS_023_tuple_exact_same_type.ets` | Tuple field overridden by identical tuple type | tuple exact type | PASS |
| `FIELD_INHERIT_PASS_024_late_init_overrides_normal_field.ets` | Late-init field overrides normal same-type field | late-init access behaves as `T` | PASS |
| `FIELD_INHERIT_PASS_025_normal_overrides_late_init_field.ets` | Normal field overrides late-init same-type field | late-init access behaves as `T` | PASS |
| `FIELD_INHERIT_PASS_026_static_base_instance_child_same_name.ets` | Superclass static and subclass instance field share name | static members are not inherited as instance members | PASS |
| `FIELD_INHERIT_PASS_027_instance_base_static_child_same_name.ets` | Superclass instance and subclass static field share name | static and instance member scopes are distinguishable | PASS |
| `FIELD_INHERIT_PASS_028_export_abstract_field_child_instance.ets` | Exported abstract class abstract field implemented by concrete subclass and used through subclass instance | abstract field implementation and subclass instance access | PASS |

## Compile-Fail Cases

| Case | Test Point | Spec Focus | Expected |
|---|---|---|---|
| `FIELD_INHERIT_FAIL_001_different_type.ets` | Override field type differs | same-type field override | FAIL |
| `FIELD_INHERIT_FAIL_002_override_no_super_field.ets` | `override` used without superclass field | explicit override target requirement | FAIL |
| `FIELD_INHERIT_FAIL_003_static_override_instance_field.ets` | `static override` field | static field cannot override instance field | FAIL |
| `FIELD_INHERIT_FAIL_004_public_overrides_protected.ets` | Public field overrides protected field | access modifier must match | FAIL |
| `FIELD_INHERIT_FAIL_005_protected_overrides_public.ets` | Protected field overrides public field | access modifier must match | FAIL |
| `FIELD_INHERIT_FAIL_006_writable_to_readonly.ets` | Writable base field overridden by readonly field | readonly modifier cannot be introduced | FAIL |
| `FIELD_INHERIT_FAIL_007_no_explicit_initialization.ets` | Overridden field not initialized | explicit initialization required | FAIL |
| `FIELD_INHERIT_FAIL_008_getter_overrides_field.ets` | Getter overrides superclass field | accessor cannot override field | FAIL |
| `FIELD_INHERIT_FAIL_009_field_overrides_accessor.ets` | Field overrides superclass accessor | field cannot override accessor | FAIL |
| `FIELD_INHERIT_FAIL_010_interface_property_type_mismatch.ets` | Field type incompatible with interface property | interface property implementation type compatibility | FAIL |
| `FIELD_INHERIT_FAIL_011_multi_interface_property_type_conflict.ets` | Multiple interfaces provide same property with incompatible types | inherited interface property type conflict | FAIL |
| `FIELD_INHERIT_FAIL_012_generic_wrong_type_parameter.ets` | Derived generic field uses wrong type parameter | generic same-type substitution | FAIL |
| `FIELD_INHERIT_FAIL_013_union_narrowing_not_same_type.ets` | Union field narrowed in override | assignability is not enough for field override | FAIL |
| `FIELD_INHERIT_FAIL_014_optional_to_required_not_same_type.ets` | Optional field overridden by required field | optional field exact type | FAIL |
| `FIELD_INHERIT_FAIL_015_private_base_field_inaccessible.ets` | Subclass reads private base field | private member inherited but inaccessible | FAIL |
| `FIELD_INHERIT_FAIL_016_field_method_same_name.ets` | Same class declares field and method with same non-static name | member name uniqueness in same status | FAIL |
| `FIELD_INHERIT_FAIL_017_static_field_not_inherited_by_child_name.ets` | Access superclass static field through subclass name | superclass static members are not inherited | FAIL |
| `FIELD_INHERIT_FAIL_018_writable_interface_readonly_field.ets` | Writable interface property implemented by readonly field | writable property requires setter | FAIL |
| `FIELD_INHERIT_FAIL_019_readonly_interface_write_forbidden.ets` | Write readonly property through interface reference | readonly interface access | FAIL |
| `FIELD_INHERIT_FAIL_020_getter_only_interface_write_forbidden.ets` | Write getter-only interface property | getter-only property has no setter | FAIL |
| `FIELD_INHERIT_FAIL_021_setter_only_interface_read_forbidden.ets` | Read setter-only interface property | setter-only property has no getter | FAIL |
| `FIELD_INHERIT_FAIL_022_accessor_pair_type_mismatch_field_impl.ets` | Field implements getter/setter pair with different types | field cannot implement mismatched accessor pair | FAIL |
| `FIELD_INHERIT_FAIL_025_number_vs_nullable.ets` | `int` field overridden by `int | null` | nullish exact type | FAIL |
| `FIELD_INHERIT_FAIL_026_nullable_vs_undefined_union.ets` | `int | null` field overridden by `int | undefined` | nullish exact type | FAIL |
| `FIELD_INHERIT_FAIL_027_literal_to_base_type.ets` | Literal field overridden by base `string` | literal exact type | FAIL |
| `FIELD_INHERIT_FAIL_028_base_type_to_literal_type.ets` | Base `string` field overridden by literal type | literal exact type | FAIL |
| `FIELD_INHERIT_FAIL_029_array_element_type_mismatch.ets` | `Object[]` field overridden by `string[]` | array exact element type | FAIL |
| `FIELD_INHERIT_FAIL_030_tuple_length_mismatch.ets` | Tuple overridden by tuple with different length | tuple exact shape | FAIL |
| `FIELD_INHERIT_FAIL_031_generic_instance_type_mismatch.ets` | `Box<Object>` field overridden by `Box<string>` | generic instance exact type | FAIL |
| `FIELD_INHERIT_FAIL_034_base_field_child_implements_conflicting_interface.ets` | Inherited base field conflicts with newly implemented interface property | inherited field/interface property type compatibility | FAIL |
| `FIELD_INHERIT_FAIL_035_field_overrides_getter_only_accessor.ets` | Field overrides getter-only accessor | field/accessor incompatibility | FAIL |
| `FIELD_INHERIT_FAIL_036_field_overrides_setter_only_accessor.ets` | Field overrides setter-only accessor | field/accessor incompatibility | FAIL |
| `FIELD_INHERIT_FAIL_037_accessor_overrides_field_multilevel.ets` | Accessor in leaf overrides inherited root field | multilevel field/accessor incompatibility | FAIL |

## Runtime Cases

| Case | Test Point | Spec Focus | Expected |
|---|---|---|---|
| `FIELD_INHERIT_RT_001_base_and_derived_read_consistency.ets` | Base and derived references read same overridden field value | no duplicate field storage for override | PASS |
| `FIELD_INHERIT_RT_002_write_through_base_reference.ets` | Write through base reference then read through derived reference | polymorphic field write consistency | PASS |
| `FIELD_INHERIT_RT_003_interface_reference_consistency.ets` | Interface and class references observe same field | implicit interface accessor delegates to field | PASS |
| `FIELD_INHERIT_RT_004_initializer_order_final_value.ets` | Base and derived field initializers both execute | initializer preservation and final value | PASS |
| `FIELD_INHERIT_RT_005_cast_reference_consistency.ets` | Cast among base, derived, and interface references preserves field value | cast does not split field storage | PASS |
| `FIELD_INHERIT_RT_006_grandchild_overrides_root_field.ets` | Grandchild override visible through root reference | transitive superclass field override | PASS |

## Known Issues

| Case | Test Point | Current Result | Expected/Concern |
|---|---|---|---|
| `FIELD_INHERIT_KNOWN_ISSUE_001_generic_concrete_implicit_override_split_storage.ets` | Generic base field override after concrete instantiation | implementation mismatch | overridden field should behave as one field |
| `FIELD_INHERIT_KNOWN_ISSUE_002_generic_concrete_explicit_override_crash.ets` | Explicit override after generic instantiation | compiler crash | should report/compile deterministically |
| `FIELD_INHERIT_KNOWN_ISSUE_003_override_field_lambda_pseudo_initialization.ets` | Constructor initialization hidden in lambda | accepted | overridden field should require actually executed initialization |
| `FIELD_INHERIT_KNOWN_ISSUE_004_override_field_dead_branch_pseudo_initialization.ets` | Constructor initialization hidden in dead branch | accepted | overridden field should require actually executed initialization |
| `FIELD_INHERIT_KNOWN_ISSUE_005_override_field_after_return_pseudo_initialization.ets` | Constructor initialization after return | accepted | overridden field should require actually executed initialization |
| `FIELD_INHERIT_KNOWN_ISSUE_006_abstract_field_missing_implementation.ets` | Non-abstract subclass omits inherited abstract field implementation | accepted and reads implicit default value | should be reviewed against abstract class field implementation requirement |
