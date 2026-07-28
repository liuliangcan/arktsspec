// @expect-error: ESE0355 Imported element not exported 'AnnoPrivateMeta'
import { AnnoPrivateMeta } from "./anno_meta_export"

@AnnoPrivateMeta({name: "private"})
@interface AnnoImportFail007Target {}
