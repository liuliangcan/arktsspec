// @expect-error: ESE0044 The required field 'name' must be specified. Fields without default values cannot be omitted.
import * as meta from "./anno_meta_export"

@meta.AnnoImportedMeta
@interface AnnoImportFail005Target {}
