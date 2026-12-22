# error

Use this package when a platform call fails and you need to throw that failure as a value: the raw POSIX or Win32 error number, optionally with the operation that failed and where it was called from.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/error", branch: "main")`
- `.product(name: "Error", package: "error")`
- `.product(name: "Error Test Support", package: "error")`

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

### Error_Test_Support

- `Error.Code.Laws` (enum)
- `Error.Context.Laws` (enum)
- `Error.File.Laws` (enum)
- `Error.Laws` (enum)

## Laws

- `Error::Error.Code.Laws.distinction(posix:win32:)`
- `Error::Error.Code.Laws.equality(_:_:)`
- `Error::Error.Code.Laws.identity(posix:)`
- `Error::Error.Code.Laws.identity(win32:)`
- `Error::Error.Context.Laws.retention(operation:function:file:line:)`
- `Error::Error.File.Laws.retention(id:)`
- `Error::Error.Laws.capture(_:code:operation:function:file:line:)`
- `Error::Error.Laws.description(_:)`
- `Error::Error.Laws.equality(_:_:)`
