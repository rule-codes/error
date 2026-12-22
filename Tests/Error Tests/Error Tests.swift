import Error
import Error_Test_Support
import Testing

enum `Error Tests` {}

extension `Error Tests` {
    @Suite
    struct `Errors capture their call site and describe themselves` {

        @Test
        func `capturing records the operation, calling function, file and line`() {
            let line: UInt32 = #line + 1
            let error = Error.capturing(.posix(2), operation: "open")
            let held = Error.Laws.capture(error, code: .posix(2), operation: "open", line: line)
            #expect(held)
            #expect(error.code == .posix(2))
            #expect(error.context?.file.id.hasSuffix("/Error Tests.swift") == true)
            #expect(error.context?.function == "capturing records the operation, calling function, file and line()")
        }

        static let helperLine: UInt32 = #line + 3

        static func capturedOneLevelDown() -> Error::Error {
            Error.capturing(.posix(9), operation: "nested")
        }

        @Test
        func `a helper's call site is the helper, not the library`() {
            let held = Error.Laws.capture(
                Self.capturedOneLevelDown(),
                code: .posix(9),
                operation: "nested",
                function: "capturedOneLevelDown()",
                line: Self.helperLine
            )
            #expect(held)
        }

        @Test
        func `an explicit file and line override the call site`() {
            let fromLiteral = Error.capturing(.posix(1), operation: "x", file: "Custom/Path.swift", line: 7)
            let fromValue = Error.capturing(.posix(1), operation: "x", file: Error.File(id: "Other/File.swift"), line: 8)
            #expect(Error.Laws.capture(fromLiteral, code: .posix(1), operation: "x", file: "Custom/Path.swift", line: 7))
            #expect(Error.Laws.capture(fromValue, code: .posix(1), operation: "x", file: "Other/File.swift", line: 8))
        }

        @Test
        func `an error without context describes only its code`() {
            #expect(Error.Laws.description(Error(code: .win32(5))))
            #expect(Error(code: .win32(5)).description == "win32(5)")
        }

        @Test
        func `an error with context describes operation, code and location`() {
            let error = Error(
                code: .posix(13),
                context: .init(operation: "read", function: "load()", file: .init(id: "Module/File.swift"), line: 42)
            )
            #expect(Error.Laws.description(error))
            #expect(error.description == "read: posix(13) at load() (Module/File.swift:42)")
        }

        @Test
        func `errors with the same code but different context are distinct`() {
            let a = Error(code: .posix(1))
            let b = Error.capturing(.posix(1), operation: "close")
            #expect(Error.Laws.equality(a, b))
            #expect(Error.Laws.equality(a, Error(code: .posix(1))))
            #expect(Error.Laws.equality(b, Error.capturing(.posix(1), operation: "close", line: 1)))
            #expect(a != b)
            #expect(a == Error(code: .posix(1)))
        }
    }
}
