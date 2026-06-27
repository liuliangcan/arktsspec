import { AnnoEnumDefault, AnnoEnumDefaultStatus } from "./anno_enum_default_export"

@AnnoEnumDefault({mem: AnnoEnumDefaultStatus.other})
class AnnoImportPass004Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass004Class() instanceof AnnoImportPass004Class)
}

