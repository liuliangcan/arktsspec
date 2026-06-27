@interface AnnoPass003Preamble {
  authorName: string
  revision: number = 1
}

@AnnoPass003Preamble({revision: 2, authorName: "John"})
class AnnoPass003A {}

@AnnoPass003Preamble({authorName: "Bob"})
class AnnoPass003B {}

function main(): void {
  arktest.assertTrue(new AnnoPass003A() instanceof AnnoPass003A)
  arktest.assertTrue(new AnnoPass003B() instanceof AnnoPass003B)
}

