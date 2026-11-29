// Copyright 2026-present 650 Industries. All rights reserved.

// The previous shapes of the host function closures, without the runtime. The code that
// `expo-modules-macros` 0.42 generates passes closures of these shapes to `setProperty(_:function:)`: an
// `async` function, whose body takes no runtime either, and a synchronous function that returns nothing
// and doesn't use the runtime. Keep them until the macros generate the new shapes. Don't deprecate them:
// the compiler reports a deprecation warning in each macro expansion that uses them.

extension JavaScriptRuntime {
  /// The previous shape of ``AsyncHostFunctionClosure``: neither the closure nor its body gets the runtime.
  public typealias AsyncFunctionClosure =
    @JavaScriptActor (
      _ this: borrowing JavaScriptBorrowedValue,
      _ arguments: consuming JavaScriptValuesBuffer
    ) throws -> @JavaScriptActor () async throws -> JavaScriptValue

  /// The previous closure of a synchronous host function that returns `undefined` to JavaScript. A
  /// ``HostFunctionClosure`` that doesn't write its result slot does the same.
  public typealias VoidFunctionClosure =
    @JavaScriptActor (
      _ this: borrowing JavaScriptBorrowedValue,
      _ arguments: consuming JavaScriptValuesBuffer
    ) throws -> Void
}

extension JavaScriptObject {
  /// `setProperty(_:function:)` for an ``JavaScriptRuntime/AsyncFunctionClosure``, the previous shape of
  /// ``JavaScriptRuntime/AsyncHostFunctionClosure``.
  @_alwaysEmitIntoClient
  @JavaScriptActor
  public func setProperty(_ name: String, function: sending @escaping JavaScriptRuntime.AsyncFunctionClosure) {
    setProperty(name) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        runtime: borrowing JavaScriptRuntime
      ) in
      let body = try function(this, arguments)
      return { _ in try await body() }
    }
  }

  /// `setProperty(_:function:)` with a symbol key for an ``JavaScriptRuntime/AsyncFunctionClosure``, the
  /// previous shape of ``JavaScriptRuntime/AsyncHostFunctionClosure``.
  @_alwaysEmitIntoClient
  @JavaScriptActor
  public func setProperty(
    _ symbol: borrowing JavaScriptSymbol,
    function: sending @escaping JavaScriptRuntime.AsyncFunctionClosure
  ) {
    setProperty(symbol) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        runtime: borrowing JavaScriptRuntime
      ) in
      let body = try function(this, arguments)
      return { _ in try await body() }
    }
  }

  /// `setProperty(_:function:)` for a ``JavaScriptRuntime/VoidFunctionClosure``, through a
  /// ``JavaScriptRuntime/HostFunctionClosure`` that doesn't write its result slot.
  @_alwaysEmitIntoClient
  @_disfavoredOverload
  @JavaScriptActor
  public func setProperty(_ name: String, function: sending @escaping JavaScriptRuntime.VoidFunctionClosure) {
    setProperty(name) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        result: borrowing JavaScriptValue.Slot,
        runtime: borrowing JavaScriptRuntime
      ) in
      try function(this, arguments)
    }
  }

  /// `setProperty(_:function:)` with a symbol key for a ``JavaScriptRuntime/VoidFunctionClosure``,
  /// through a ``JavaScriptRuntime/HostFunctionClosure`` that doesn't write its result slot.
  @_alwaysEmitIntoClient
  @_disfavoredOverload
  @JavaScriptActor
  public func setProperty(
    _ symbol: borrowing JavaScriptSymbol,
    function: sending @escaping JavaScriptRuntime.VoidFunctionClosure
  ) {
    setProperty(symbol) {
      (
        this: borrowing JavaScriptBorrowedValue,
        arguments: consuming JavaScriptValuesBuffer,
        result: borrowing JavaScriptValue.Slot,
        runtime: borrowing JavaScriptRuntime
      ) in
      try function(this, arguments)
    }
  }
}
