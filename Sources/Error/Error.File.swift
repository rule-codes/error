extension Error::Error {

    @frozen
    public struct File: Equatable, Hashable {

        public let id: Swift::String

        @inlinable
        public init(id: Swift::String) {
            self.id = id
        }
    }
}

extension Error::Error.File: Swift::ExpressibleByStringLiteral {

    @inlinable
    public init(stringLiteral value: Swift::String) {
        self.init(id: value)
    }
}
