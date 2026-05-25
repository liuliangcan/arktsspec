class OverloadPass006Processor {
  overload process { processInt, processString }

  processInt(p: int): string {
    return 'int:' + p.toString()
  }

  processString(p: string): string {
    return 'string:' + p
  }
}

function main(): void {
  let p: OverloadPass006Processor = new OverloadPass006Processor()
  arktest.assertEQ(p.process(6), 'int:6')
  arktest.assertEQ(p.process('ark'), 'string:ark')
}
