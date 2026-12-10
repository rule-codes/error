public import Error

extension Error::Error.File {

    @frozen
    public enum Laws {}
}

extension Error::Error.File.Laws {

    @inlinable
    public static func retention(id: Swift::String) -> Bool {
        let file = Error::Error.File(id: id)
        return file.id == id && Error::Error.File(stringLiteral: id) == file
    }
}
