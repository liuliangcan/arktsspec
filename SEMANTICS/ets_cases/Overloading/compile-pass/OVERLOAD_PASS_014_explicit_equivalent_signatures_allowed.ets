function overloadPass014StringArray(p: Array<string>): string {
  return 'string:' + p[0]
}

function overloadPass014IntArray(p: Array<int>): string {
  return 'int:' + p[0].toString()
}

overload overloadPass014Select { overloadPass014StringArray, overloadPass014IntArray }

function main(): void {
  let strings: Array<string> = ['ark']
  let ints: Array<int> = [14]

  arktest.assertEQ(overloadPass014Select(strings), 'string:ark')
  arktest.assertEQ(overloadPass014Select(ints), 'int:14')
}
