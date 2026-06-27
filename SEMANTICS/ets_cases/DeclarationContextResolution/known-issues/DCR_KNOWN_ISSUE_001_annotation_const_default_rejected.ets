import { DcrAnnoConstDefault } from "../modules/dcr_annotation_defaults"

@DcrAnnoConstDefault
class DcrKnownIssue001Class {}

function main(): void {
  arktest.assertTrue(new DcrKnownIssue001Class() instanceof DcrKnownIssue001Class)
}

