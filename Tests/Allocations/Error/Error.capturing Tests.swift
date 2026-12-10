#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Error
    import Testing

    extension Allocations {
        // CEILING: An operation and a function too long to be held inline in a String make no allocation.
        @Test
        func `capturing with a long operation and function makes no allocation`() {
            Self.record("Error::Error.capturing(_:operation:function:file:line:)", expected: 0) {
                Benchmark.consume(
                    Error::Error.capturing(
                        .posix(2),
                        operation: "opening the configuration file for reading",
                        function: "loadConfiguration(from:fallingBackTo:)"
                    )
                )
            }
        }
    }
#endif
