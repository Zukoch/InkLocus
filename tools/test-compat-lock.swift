import Foundation
@main
struct CompatLockSmoke {
    enum Failure: Error { case expected }
    static func main() {
        let lock = CompatibilityLock(0)
        DispatchQueue.concurrentPerform(iterations: 10000) { _ in
            lock.withLock { $0 += 1 }
        }
        precondition(lock.withLock { $0 } == 10000)
        do {
            try lock.withLock { _ in throw Failure.expected }
            fatalError("expected throw")
        } catch Failure.expected {} catch { fatalError("wrong error") }
        lock.withLock { $0 += 1 }
        precondition(lock.withLock { $0 } == 10001)
        print("PASS: lock serializes concurrent mutations and releases after throwing")
    }
}
