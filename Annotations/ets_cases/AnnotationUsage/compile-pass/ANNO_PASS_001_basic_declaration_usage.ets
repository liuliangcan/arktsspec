@interface AnnoPass001Author {
  authorName: string
}

@AnnoPass001Author({authorName: "Bob"})
class AnnoPass001Class {}

function main(): void {
  let c: AnnoPass001Class = new AnnoPass001Class()
  arktest.assertTrue(c instanceof AnnoPass001Class)
}

