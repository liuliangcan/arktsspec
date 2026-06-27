@interface AnnoPass011A {
  name: string = "a"
}

@interface AnnoPass011B {
  name: string = "b"
}

@AnnoPass011A({name: "first"})
@AnnoPass011B({name: "second"})
class AnnoPass011Class {}

function main(): void {
  arktest.assertTrue(new AnnoPass011Class() instanceof AnnoPass011Class)
}
