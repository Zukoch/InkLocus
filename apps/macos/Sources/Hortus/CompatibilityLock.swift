import Foundation

/// A macOS 14-safe scoped lock. Value is only accessed inside the locked scope.
/// Reentrant calls are disallowed, matching the original mutex semantics.
final class CompatibilityLock<Value: Sendable>: @unchecked Sendable {
    private let lock = NSLock()
    private var value: Value

    init(_ initialValue: Value) {
        value = initialValue
    }

    func withLock<Result: Sendable>(_ operation: (inout Value) throws -> Result) rethrows -> Result {
        lock.lock()
        defer { lock.unlock() }
        return try operation(&value)
    }
}
