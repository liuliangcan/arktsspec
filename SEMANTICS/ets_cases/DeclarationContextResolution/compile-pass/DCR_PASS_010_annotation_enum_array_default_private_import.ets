import { DcrAnnoEnumArrayDefault } from "../modules/dcr_annotation_defaults"

@DcrAnnoEnumArrayDefault
class DcrPass010Class {}

function main(): void {
  arktest.assertTrue(new DcrPass010Class() instanceof DcrPass010Class)
}

