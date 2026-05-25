// @expect-error: ESE0356 Cannot find imported element 'ExportFail015Hidden'
import { ExportFail015Hidden } from './EXPORT_FAIL_015_export_star_does_not_export_hidden_barrel'

let v: ExportFail015Hidden = new ExportFail015Hidden()
