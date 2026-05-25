// @expect-error: ESE0355 Imported element not exported 'ExportFail001HiddenClass'
import { ExportFail001HiddenClass } from './EXPORT_FAIL_001_unexported_class_provider'

let v: ExportFail001HiddenClass = new ExportFail001HiddenClass()
