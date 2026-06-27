@interface AnnoPass008Marker {}

@AnnoPass008Marker
class AnnoPass008Class {}

@AnnoPass008Marker
function annoPass008Func(): int {
  return 8
}

function main(): void {
  arktest.assertEQ(annoPass008Func(), 8)
  arktest.assertTrue(new AnnoPass008Class() instanceof AnnoPass008Class)
}
