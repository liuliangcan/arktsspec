import { AnnoModuleMark } from "./anno_export"

@AnnoModuleMark({name: "named"})
class AnnoImportPass001Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass001Class() instanceof AnnoImportPass001Class)
}

