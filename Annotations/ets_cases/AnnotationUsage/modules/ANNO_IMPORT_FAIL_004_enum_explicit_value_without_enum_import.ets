import { AnnoEnumDefault } from "./anno_enum_default_export"

// @expect-error: ESE0012 Invalid value for annotation field, expected a constant literal.
// @expect-error: ESE0143 Unresolved reference AnnoEnumDefaultStatus
@AnnoEnumDefault({mem: AnnoEnumDefaultStatus.def})
class AnnoImportFail004Class {}
