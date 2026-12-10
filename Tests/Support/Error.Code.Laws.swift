public import Error

extension Error::Error.Code {

    @frozen
    public enum Laws {}
}

extension Error::Error.Code.Laws {

    @inlinable
    public static func identity(posix value: Int32) -> Bool {
        let code = Error::Error.Code.posix(value)
        return code.posix == value && code.win32 == nil && code.description == "posix(\(value))"
    }

    @inlinable
    public static func identity(win32 value: UInt32) -> Bool {
        let code = Error::Error.Code.win32(value)
        return code.win32 == value && code.posix == nil && code.description == "win32(\(value))"
    }

    @inlinable
    public static func distinction(posix: Int32, win32: UInt32) -> Bool {
        Error::Error.Code.posix(posix) != Error::Error.Code.win32(win32)
    }

    @inlinable
    public static func equality(_ lhs: Error::Error.Code, _ rhs: Error::Error.Code) -> Bool {
        let equal = lhs == rhs
        return equal == (lhs.posix == rhs.posix && lhs.win32 == rhs.win32)
            && (!equal || lhs.hashValue == rhs.hashValue)
    }
}
