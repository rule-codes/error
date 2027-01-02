import Error
import Testing

enum `Error Tests` {}

extension `Error Tests` {
    @Suite
    struct `Errors capture their call site and describe themselves` {

        @Test
        func `capturing records the operation, calling function, file and line`() {
            let line: UInt32 = #line + 1
            let error = Error.capturing(.posix(2), operation: "open")
            let file: Error.File = #fileID
            #expect(error.code == .posix(2))
            #expect(error.context?.operation == "open")
            #expect(error.context?.file == file)
            #expect(error.context?.line == line)
            #expect(error.context?.function == "capturing records the operation, calling function, file and line()")
        }

        static let helperLine: UInt32 = #line + 3

        static func capturedOneLevelDown() -> Error::Error {
            Error.capturing(.posix(9), operation: "nested")
        }

        @Test
        func `a helper's call site is the helper, not the library`() {
            let error = Self.capturedOneLevelDown()
            let context = Error.Context(
                operation: "nested",
                function: "capturedOneLevelDown()",
                file: #fileID,
                line: Self.helperLine
            )
            #expect(error.code == .posix(9))
            #expect(error.context == context)
        }

        @Test
        func `an explicit file and line override the call site`() {
            let fromLiteral = Error.capturing(.posix(1), operation: "x", file: "Custom/Path.swift", line: 7)
            let fromValue = Error.capturing(.posix(1), operation: "x", file: Error.File(id: "Other/File.swift"), line: 8)
            #expect(fromLiteral.context?.file == "Custom/Path.swift")
            #expect(fromLiteral.context?.line == 7)
            #expect(fromValue.context?.file == "Other/File.swift")
            #expect(fromValue.context?.line == 8)
        }

        @Test
        func `an error without context describes only its code`() {
            #expect(Error(code: .win32(5)).description == "win32(5)")
        }

        @Test
        func `an error with context describes operation, code and location`() {
            let error = Error(
                code: .posix(13),
                context: .init(operation: "read", function: "load()", file: .init(id: "Module/File.swift"), line: 42)
            )
            #expect(error.description == "read: posix(13) at load() (Module/File.swift:42)")
        }

        @Test
        func `errors with the same code but different context are distinct`() {
            let a = Error(code: .posix(1))
            let b = Error.capturing(.posix(1), operation: "close")
            #expect(a != b)
            #expect(a == Error(code: .posix(1)))
            #expect(a.hashValue == Error(code: .posix(1)).hashValue)
            #expect(b != Error.capturing(.posix(1), operation: "close", line: 1))
        }
    }
}
