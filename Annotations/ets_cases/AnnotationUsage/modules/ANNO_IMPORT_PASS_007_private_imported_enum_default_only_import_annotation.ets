import { AnnoEnumPrivateDefault } from "./anno_enum_private_default_export"

@AnnoEnumPrivateDefault
class AnnoImportPass007Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass007Class() instanceof AnnoImportPass007Class)
}

