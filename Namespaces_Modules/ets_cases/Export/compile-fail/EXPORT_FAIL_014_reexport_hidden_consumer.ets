// @expect-error: ESE0371 Cannot find type 'ExportFail014Hidden'
import { ExportFail014Hidden } from './EXPORT_FAIL_014_reexport_hidden_barrel'

let v: ExportFail014Hidden = new ExportFail014Hidden()
