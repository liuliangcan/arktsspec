// @expect-error: import type cannot import an annotation.
import type { AnnoModuleMark } from "./anno_export"

@AnnoModuleMark({name: "bad"})
class AnnoImportFail001Class {}

