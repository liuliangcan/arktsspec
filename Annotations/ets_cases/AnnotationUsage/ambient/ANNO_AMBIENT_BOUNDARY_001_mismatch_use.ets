import { AnnoAmbientMismatch } from "./ambient_mismatch"

// Spec boundary: ambient annotation and implementation annotation must be
// exactly identical. Single-file compilation can pass because it only sees
// the imported declaration; validate this case with multi-file link flow.
@AnnoAmbientMismatch({version: 1})
class AnnoAmbientBoundary001Class {}

function main(): void {
  arktest.assertTrue(new AnnoAmbientBoundary001Class() instanceof AnnoAmbientBoundary001Class)
}
