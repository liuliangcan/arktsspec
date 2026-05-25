// @expect-error: ESE125125 Initializers are not allowed in ambient contexts: ambientConstFail001Count
import { ambientConstFail001Count } from './AMBIENT_CONST_FAIL_001_declare_const_initializer.d'

let value: int = ambientConstFail001Count
