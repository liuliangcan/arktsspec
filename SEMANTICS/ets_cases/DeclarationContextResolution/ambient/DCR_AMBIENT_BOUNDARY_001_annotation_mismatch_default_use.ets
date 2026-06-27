import { DcrAmbientMismatchAnno } from "./dcr_ambient_annotation_mismatch"

@DcrAmbientMismatchAnno
class DcrAmbientBoundary001Class {}

function main(): void {
  arktest.assertTrue(new DcrAmbientBoundary001Class() instanceof DcrAmbientBoundary001Class)
}

