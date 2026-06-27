import { DcrFieldInitClass } from "../modules/dcr_class_defaults"

class DcrBadUseSiteField extends DcrFieldInitClass {
  // @expect-error: ESE0143 Unresolved reference DcrEnum
  value2: Object = DcrEnum.one
}

