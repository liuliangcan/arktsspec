interface ObjThisLambdaPass003Reader {
  value: int
  read(): int
}

class ObjThisLambdaPass003Maker {
  make(value: int): ObjThisLambdaPass003Reader {
    let build = () => {
      const reader: ObjThisLambdaPass003Reader = {
        value: value,
        read() {
          return this.value
        },
      }
      return reader
    }
    return build()
  }
}

function main(): void {
  let reader: ObjThisLambdaPass003Reader = new ObjThisLambdaPass003Maker().make(33)
  arktest.assertEQ(reader.read(), 33)
}

