import Error
import Testing

enum `Error.Code Tests` {}

extension `Error.Code Tests` {
    @Suite
    struct `Error codes preserve platform identity value equality and descriptions` {
    }
}

extension `Error.Code Tests`.`Error codes preserve platform identity value equality and descriptions` {
    @Suite struct `Error code accessors equality and descriptions distinguish cases and values` {}

    @Suite struct `Error codes keep extreme values` {}

    @Suite struct `No error code integration cases are defined` {}
}

extension `Error.Code Tests`.`Error codes preserve platform identity value equality and descriptions`.`Error code accessors equality and descriptions distinguish cases and values` {

    @Test
    func `POSIX error codes keep their number and platform`() {
        #expect(Error.Code.posix(2).posix == 2)
        #expect(Error.Code.posix(2).win32 == nil)
    }

    @Test
    func `Win32 error codes keep their number and platform`() {
        #expect(Error.Code.win32(2).win32 == 2)
        #expect(Error.Code.win32(2).posix == nil)
    }

    @Test
    func `Error code equality distinguishes numeric values and platforms`() {
        let a = Error.Code.posix(1)
        let b = Error.Code.posix(1)
        let c = Error.Code.posix(2)
        let d = Error.Code.win32(1)

        #expect(a == b)
        #expect(a.hashValue == b.hashValue)
        #expect(a != c)
        #expect(a != d)
    }

    @Test
    func `Error code descriptions include their platform and numeric value`() {
        #expect(Error.Code.posix(13).description == "posix(13)")
        #expect(Error.Code.win32(5).description == "win32(5)")
    }
}

extension `Error.Code Tests`.`Error codes preserve platform identity value equality and descriptions`.`Error codes keep extreme values` {

    @Test
    func `extreme code values keep their platform and value`() {
        #expect(Error.Code.posix(.min).posix == .min)
        #expect(Error.Code.posix(.min).win32 == nil)
        #expect(Error.Code.posix(.min).description == "posix(-2147483648)")
        #expect(Error.Code.posix(.max).posix == .max)
        #expect(Error.Code.posix(.max).description == "posix(2147483647)")
        #expect(Error.Code.win32(.max).win32 == .max)
        #expect(Error.Code.win32(.max).posix == nil)
        #expect(Error.Code.win32(.max).description == "win32(4294967295)")
        #expect(Error.Code.win32(0).win32 == 0)
        #expect(Error.Code.win32(0).description == "win32(0)")
        #expect(Error.Code.posix(0) != Error.Code.win32(0))
    }
}
