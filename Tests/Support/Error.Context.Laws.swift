public import Error

extension Error::Error.Context {

    @frozen
    public enum Laws {}
}

extension Error::Error.Context.Laws {

    @inlinable
    public static func retention(
        operation: Swift::String,
        function: Swift::String,
        file: Error::Error.File,
        line: UInt32
    ) -> Bool {
        let context = Error::Error.Context(operation: operation, function: function, file: file, line: line)
        return context.operation == operation
            && context.function == function
            && context.file == file
            && context.line == line
            && context.description == "\(operation) at \(function) (\(file.id):\(line))"
    }
}
