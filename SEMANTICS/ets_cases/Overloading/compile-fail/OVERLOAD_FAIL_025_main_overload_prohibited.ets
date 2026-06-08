function main(): void {}

// @expect-error: ESE0373 Main overload is not enabled
function main(p: string[]): void {}
