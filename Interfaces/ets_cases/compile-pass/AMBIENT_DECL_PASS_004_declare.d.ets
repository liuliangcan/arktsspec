export declare interface AmbientBase {
  id(): int
}

export declare interface AmbientWithDefault extends AmbientBase {
  default label(prefix: string): string
  value(s: string): string
}
