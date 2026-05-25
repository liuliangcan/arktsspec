class ExportFail013A {}
class ExportFail013B {}

export default ExportFail013A

// @expect-error: ESE0374 Only one default export is allowed in a module
export default ExportFail013B
