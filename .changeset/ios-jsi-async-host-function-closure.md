---
'expo-modules-jsi': major
'expo-modules-core': patch
---

[iOS] `JavaScriptRuntime.createAsyncFunction` and the async `JavaScriptObject.setProperty(_:function:)` take a `JavaScriptRuntime.AsyncHostFunctionClosure`, which also gets the runtime of the call, so it doesn't need to capture the runtime. `JavaScriptRuntime.createFunction` doesn't take a `VoidFunctionClosure` anymore: use a `HostFunctionClosure` that doesn't write its result slot, which returns `undefined`.
