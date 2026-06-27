// @expect-error: Renaming an annotation in import is not supported.
import { AnnoModuleMark as RenamedAnno } from "./anno_export"

@RenamedAnno({name: "bad"})
class AnnoImportFail002Class {}

// file: export.ets
export declare enum Reu {
    def = 0
}
export @interface Res {
    mem : Reu = Reu.def
}

// file: main.ets
import { Res } from './expert'
@Res
class A{}