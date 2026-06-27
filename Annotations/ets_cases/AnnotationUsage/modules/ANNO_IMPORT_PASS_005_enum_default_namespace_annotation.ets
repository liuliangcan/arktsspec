import * as anno from "./anno_enum_default_export"

@anno.AnnoEnumDefault
class AnnoImportPass005Class {}

function main(): void {
  arktest.assertTrue(new AnnoImportPass005Class() instanceof AnnoImportPass005Class)
}

