// @expect-error: ESE0041 Duplicate annotations are not allowed. The annotation 'AnnoImportedMeta' has already been applied to this element.
import * as meta from "./anno_meta_export"

@meta.AnnoImportedMeta({name: "first"})
@meta.AnnoImportedMeta({name: "second"})
@interface AnnoImportFail006Target {}
