import { DcrAnnoEnumDefault } from "../modules/dcr_annotation_defaults"

@DcrAnnoEnumDefault
class DcrPass008Class {}

function main(): void {
  arktest.assertTrue(new DcrPass008Class() instanceof DcrPass008Class)
}

