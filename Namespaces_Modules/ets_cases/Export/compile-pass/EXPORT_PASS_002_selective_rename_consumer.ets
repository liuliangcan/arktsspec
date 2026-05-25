import { ExportPass002Public } from './EXPORT_PASS_002_selective_rename_provider'

function main(): void {
  let v: ExportPass002Public = new ExportPass002Public()
  arktest.assertEQ(v.value(), 2)
}
