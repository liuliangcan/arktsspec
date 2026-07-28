// Known issue: expected pass, but current toolchain reports ESE0006 for an unqualified imported custom meta-annotation.
import { AnnoImportedMeta } from "./anno_meta_export"

@AnnoImportedMeta({name: "NamedMeta", revision: 2})
@interface AnnoImportPass008Target {}
