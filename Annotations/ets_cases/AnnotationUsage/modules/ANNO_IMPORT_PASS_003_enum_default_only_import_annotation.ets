import { AnnoEnumDefault } from "./anno_enum_default_export"

@AnnoEnumDefault
class AnnoImportPass003Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass003Class() instanceof AnnoImportPass003Class)
}

