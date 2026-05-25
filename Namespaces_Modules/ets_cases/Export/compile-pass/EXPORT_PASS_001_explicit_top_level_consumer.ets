import {
  ExportPass001Class,
  ExportPass001Interface,
  exportPass001Function,
  exportPass001Value,
  exportPass001Const,
  ExportPass001Alias
} from './EXPORT_PASS_001_explicit_top_level_provider'

class ExportPass001Impl implements ExportPass001Interface {
  value(): int {
    return 5
  }
}

function main(): void {
  let c: ExportPass001Class = new ExportPass001Class()
  let i: ExportPass001Interface = new ExportPass001Impl()
  let a: ExportPass001Alias = c
  arktest.assertEQ(c.value(), 1)
  arktest.assertEQ(i.value(), 5)
  arktest.assertEQ(a.value(), 1)
  arktest.assertEQ(exportPass001Function(), 2)
  arktest.assertEQ(exportPass001Value, 3)
  arktest.assertEQ(exportPass001Const, 4)
}
