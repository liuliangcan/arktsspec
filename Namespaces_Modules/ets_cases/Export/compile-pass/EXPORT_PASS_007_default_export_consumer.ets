import ExportPass007Default from './EXPORT_PASS_007_default_export_provider'

function main(): void {
  let v: ExportPass007Default = new ExportPass007Default()
  arktest.assertEQ(v.value(), 7)
}
