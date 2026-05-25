declare const ambientConstPass002Count: int
declare let ambientConstPass002Text: string

declare namespace AmbientConstPass002NS {
  const value: int
  let text: string
}

function useAmbientConstPass002(): int {
  return ambientConstPass002Count + AmbientConstPass002NS.value + ambientConstPass002Text.length + AmbientConstPass002NS.text.length
}
