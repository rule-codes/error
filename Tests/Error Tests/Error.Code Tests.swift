import Error
import Error_Test_Support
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
        #expect(Error.Code.Laws.identity(posix: 2))
        #expect(Error.Code.posix(2).posix == 2)
        #expect(Error.Code.posix(2).win32 == nil)
    }

    @Test
    func `Win32 error codes keep their number and platform`() {
        #expect(Error.Code.Laws.identity(win32: 2))
        #expect(Error.Code.win32(2).win32 == 2)
        #expect(Error.Code.win32(2).posix == nil)
    }

    @Test
    func `Error code equality distinguishes numeric values and platforms`() {
        let a = Error.Code.posix(1)
        let b = Error.Code.posix(1)
        let c = Error.Code.posix(2)
        let d = Error.Code.win32(1)

        #expect(Error.Code.Laws.equality(a, b))
        #expect(Error.Code.Laws.equality(a, c))
        #expect(Error.Code.Laws.equality(a, d))
        #expect(Error.Code.Laws.distinction(posix: 1, win32: 1))
        #expect(a == b)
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
        #expect(Error.Code.Laws.identity(posix: .min))
        #expect(Error.Code.Laws.identity(posix: .max))
        #expect(Error.Code.Laws.identity(win32: .max))
        #expect(Error.Code.Laws.identity(win32: 0))
        #expect(Error.Code.Laws.distinction(posix: 0, win32: 0))
    }
}
