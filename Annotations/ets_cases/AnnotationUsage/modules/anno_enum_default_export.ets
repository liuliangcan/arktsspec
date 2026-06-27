import { AnnoEnumDefaultStatus } from "./anno_enum_source"
export { AnnoEnumDefaultStatus } from "./anno_enum_source"

export @interface AnnoEnumDefault {
  mem: AnnoEnumDefaultStatus = AnnoEnumDefaultStatus.def
}

export @interface AnnoEnumArrayDefault {
  mems: AnnoEnumDefaultStatus[] = [AnnoEnumDefaultStatus.def, AnnoEnumDefaultStatus.other]
}
