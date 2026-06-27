import { DcrEnum } from "./dcr_enum"

export class DcrCtorDefaultClass {
  value: int

  constructor(v: DcrEnum = DcrEnum.one) {
    this.value = 1
  }
}

export class DcrFieldInitClass {
  private value: DcrEnum = DcrEnum.one
  private static staticValue: DcrEnum = DcrEnum.zero

  getValue(): int {
    return 1
  }

  static getStaticValue(): int {
    return 0
  }
}

export class DcrMethodDefaultClass {
  method(v: DcrEnum = DcrEnum.one): int {
    return 1
  }
}

export class DcrMethodOverrideBase {
  method(v: DcrEnum = DcrEnum.zero): int {
    return 0
  }
}

export class DcrMethodOverrideDerived extends DcrMethodOverrideBase {
  override method(v: DcrEnum = DcrEnum.one): int {
    return 1
  }
}

export class DcrExportedClassSymbol {
  value: int = 1
}

export interface DcrExportedInterfaceSymbol {
  getValue(): int
}

