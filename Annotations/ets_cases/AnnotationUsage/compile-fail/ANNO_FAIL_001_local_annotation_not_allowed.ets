function annoFail001(): void {
  // @expect-error: Annotation must be defined at the top level.
  @interface AnnoFail001Local {}
}

