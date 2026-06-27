import { DcrAnnoEnumDefault } from "../modules/dcr_annotation_defaults"

// @expect-error: ESE0012 Invalid value for annotation field, expected a constant literal.
// @expect-error: ESE0143 Unresolved reference DcrEnum
@DcrAnnoEnumDefault({value: DcrEnum.one})
class DcrFail006Class {}

