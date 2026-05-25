// @expect-error: ESE0356 Cannot find imported element 'ExportFail002Internal'
import { ExportFail002Internal } from './EXPORT_FAIL_002_renamed_original_not_visible_provider'

let v: ExportFail002Internal = new ExportFail002Internal()
