function keep<T extends "aa" | "bb">(x: T): T {
  return x
}

function main(): void {
  let x: "bb" = keep<"bb">("bb")
  arktest.assertTrue(x == "bb")
}
