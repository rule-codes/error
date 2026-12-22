public import Error

extension Error::Error {

    @frozen
    public enum Laws {}
}

extension Error::Error.Laws {

    @inlinable
    public static func equality(_ lhs: Error::Error, _ rhs: Error::Error) -> Bool {
        let equal = lhs == rhs
        return equal == (lhs.code == rhs.code && lhs.context == rhs.context)
            && (!equal || lhs.hashValue == rhs.hashValue)
    }

    @inlinable
    public static func capture(
        _ error: Error::Error,
        code: Error::Error.Code,
        operation: Swift::String,
        function: Swift::String = #function,
        file: Error::Error.File = #fileID,
        line: UInt32 = #line
    ) -> Bool {
        error.code == code
            && error.context == Error::Error.Context(operation: operation, function: function, file: file, line: line)
    }

    @inlinable
    public static func description(_ error: Error::Error) -> Bool {
        guard let context = error.context else {
            return error.description == error.code.description
        }
        return error.description
            == "\(context.operation): \(error.code) at \(context.function) (\(context.file.id):\(context.line))"
    }
}
