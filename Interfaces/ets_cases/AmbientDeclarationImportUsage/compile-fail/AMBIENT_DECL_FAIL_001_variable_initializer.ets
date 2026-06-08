// @expect-error: ESE125125 Initializers are not allowed in ambient contexts: ambientCount
declare let ambientCount: int = 1

// @expect-error: ESE125125 Initializers are not allowed in ambient contexts: ambientName
declare const ambientName: string = 'ark'
