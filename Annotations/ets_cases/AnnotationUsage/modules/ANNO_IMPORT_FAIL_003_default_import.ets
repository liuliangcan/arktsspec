// @expect-error: Default import of an annotation is not supported.
import AnnoDefault from "./anno_export"

@AnnoDefault({name: "bad"})
class AnnoImportFail003Class {}
