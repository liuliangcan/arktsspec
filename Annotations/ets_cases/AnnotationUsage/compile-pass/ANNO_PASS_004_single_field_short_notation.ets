@interface AnnoPass004Deprecated {
  fromVersion: string
}

@AnnoPass004Deprecated("5.18")
function annoPass004Foo(): string {
  return "foo"
}

@AnnoPass004Deprecated({fromVersion: "5.18"})
function annoPass004Goo(): string {
  return "goo"
}

function main(): void {
  arktest.assertEQ(annoPass004Foo(), "foo")
  arktest.assertEQ(annoPass004Goo(), "goo")
}

