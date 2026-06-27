import { AnnoAmbientPass } from "./ambient_anno"

@AnnoAmbientPass({name: "ambient"})
class AnnoAmbientPass001Class {}

function main(): void {
  arktest.assertTrue(new AnnoAmbientPass001Class() instanceof AnnoAmbientPass001Class)
}

