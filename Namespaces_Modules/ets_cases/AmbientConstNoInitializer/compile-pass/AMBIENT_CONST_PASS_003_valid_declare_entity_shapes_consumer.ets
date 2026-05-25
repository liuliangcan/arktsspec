import {
  ambientConstPass003Function,
  AmbientConstPass003Class,
  AmbientConstPass003Interface,
  AmbientConstPass003Color,
  AmbientConstPass003NS
} from './AMBIENT_CONST_PASS_003_valid_declare_entity_shapes.d'

class AmbientConstPass003Impl implements AmbientConstPass003Interface {
  requiredMethod(p: string): string {
    return p
  }
}

function useAmbientConstPass003(c: AmbientConstPass003Class, i: AmbientConstPass003Interface): int {
  let fieldValue: string = c.field
  let methodValue: string = c.method(3)
  let nsInner: AmbientConstPass003NS.Inner
  let nsEnum: AmbientConstPass003NS.InnerEnum = AmbientConstPass003NS.InnerEnum.A
  let color: AmbientConstPass003Color = AmbientConstPass003Color.Red
  let impl: AmbientConstPass003Interface = new AmbientConstPass003Impl()
  return ambientConstPass003Function(1) + AmbientConstPass003Class.version +
    i.defaultMethod() + impl.defaultMethod() + AmbientConstPass003NS.work(2) +
    AmbientConstPass003NS.value + fieldValue.length + methodValue.length
}
