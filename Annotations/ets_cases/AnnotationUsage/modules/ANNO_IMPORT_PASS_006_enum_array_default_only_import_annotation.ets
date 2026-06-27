import { AnnoEnumArrayDefault } from "./anno_enum_default_export"

@AnnoEnumArrayDefault
class AnnoImportPass006Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass006Class() instanceof AnnoImportPass006Class)
}

