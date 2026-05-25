import {
  ambientConstPass001Count,
  ambientConstPass001Name,
  AmbientConstPass001NS,
  AmbientConstPass001Class
} from './AMBIENT_CONST_PASS_001_valid_declare_values.d'

function useDeclareValues(c: AmbientConstPass001Class): int {
  let localCount: int = ambientConstPass001Count
  let localName: string = ambientConstPass001Name
  let nsValue: int = AmbientConstPass001NS.value
  let nsText: string = AmbientConstPass001NS.text
  let fieldValue: string = c.field
  return localCount + nsValue + AmbientConstPass001Class.version + localName.length + nsText.length + fieldValue.length
}
