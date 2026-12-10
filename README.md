# error

Use this package when a platform call fails and you need to throw that failure as a value: the raw POSIX or Win32 error number, optionally with the operation that failed and where it was called from.

Class: atom.

## Products

- `Error` (library)
- `Error Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Error

- `Error` (struct)
- `Error.Code` (enum)
- `Error.Context` (struct)
- `Error.File` (struct)

## Laws

- `Error::Error.Code.Laws.distinction(posix:win32:)`
- `Error::Error.Code.Laws.equality(_:_:)`
- `Error::Error.Code.Laws.identity(posix:)`
- `Error::Error.Code.Laws.identity(win32:)`
- `Error::Error.Context.Laws.retention(operation:function:file:line:)`
- `Error::Error.File.Laws.retention(id:)`
- `Error::Error.Laws.capture(_:operation:function:file:line:)`
- `Error::Error.Laws.description(_:)`
- `Error::Error.Laws.equality(_:_:)`
