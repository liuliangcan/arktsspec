export declare interface AmbientGenericBox<T> {
  value: T
  getValue(): T
}

export declare class AmbientGenericHolder<T> implements AmbientGenericBox<T> {
  value: T
  constructor(value: T)
  getValue(): T
}

export declare function identity<T>(value: T): T

export declare function makeHolder<T>(value: T): AmbientGenericHolder<T>
