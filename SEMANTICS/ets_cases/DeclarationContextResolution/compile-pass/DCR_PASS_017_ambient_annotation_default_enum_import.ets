import { DcrAmbientAnno } from "../ambient/dcr_ambient_annotation"

@DcrAmbientAnno
class DcrPass017Class {}

function main(): void {
  arktest.assertTrue(new DcrPass017Class() instanceof DcrPass017Class)
}

