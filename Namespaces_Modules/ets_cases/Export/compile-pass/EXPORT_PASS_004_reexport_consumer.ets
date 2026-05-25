import { ExportPass004Public } from './EXPORT_PASS_004_reexport_barrel'

function main(): void {
  let v: ExportPass004Public = new ExportPass004Public()
  arktest.assertEQ(v.value(), 4)
}
