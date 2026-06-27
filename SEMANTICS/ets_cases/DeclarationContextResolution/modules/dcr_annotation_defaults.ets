import { DcrEnum } from "./dcr_enum"
import { DCR_ANNOTATION_CONST_VALUE } from "./dcr_const"

export @interface DcrAnnoEnumDefault {
  value: DcrEnum = DcrEnum.one
}

export @interface DcrAnnoConstDefault {
  value: int = DCR_ANNOTATION_CONST_VALUE
}

export @interface DcrAnnoEnumArrayDefault {
  values: DcrEnum[] = [DcrEnum.zero, DcrEnum.one]
}

