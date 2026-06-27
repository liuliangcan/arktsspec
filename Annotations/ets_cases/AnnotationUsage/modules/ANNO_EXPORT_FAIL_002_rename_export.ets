@interface AnnoExportFail002Original {}

// @expect-error: Renaming an annotation in export is not supported.
export { AnnoExportFail002Original as AnnoExportFail002Renamed }
