export declare function overloadFail016Value(p: int): int

// @expect-error: ESE0143 Unresolved reference overloadFail016Missing
export declare overload overloadFail016Call { overloadFail016Value, overloadFail016Missing }
