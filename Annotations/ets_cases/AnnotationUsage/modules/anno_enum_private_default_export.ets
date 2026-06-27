import { AnnoEnumDefaultStatus } from "./anno_enum_source"

export @interface AnnoEnumPrivateDefault {
  mem: AnnoEnumDefaultStatus = AnnoEnumDefaultStatus.other
}

