import * as ns from "./anno_export"

@ns.AnnoModuleMark({name: "namespace"})
class AnnoImportPass002Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass002Class() instanceof AnnoImportPass002Class)
}

