import Foundation

/// Runtime bundle identity lets the original Hortus build and the InkLocus fork coexist.
struct ProductIdentity: Equatable, Sendable {
    let bundleIdentifier: String?
    static let inkLocusID = "com.zukochan.inklocus"
    static var current: ProductIdentity { ProductIdentity(bundleIdentifier: Bundle.main.bundleIdentifier) }

    var isInkLocus: Bool { bundleIdentifier == Self.inkLocusID }
    var name: String { isInkLocus ? "InkLocus" : "Hortus" }
    var cliName: String { isInkLocus ? "inklocus" : "hortus" }
    var environmentPrefix: String { isInkLocus ? "INKLOCUS" : "HORTUS" }

    func secretStoreURL(home: URL, environment: [String: String]) -> URL {
        // Never point InkLocus at HORTUS_DATA_DIR or the upstream credential file.
        let support: URL
        if isInkLocus, let override = environment["INKLOCUS_DATA_DIR"], override.hasPrefix("/") {
            support = URL(fileURLWithPath: override, isDirectory: true)
        } else {
            support = home.appendingPathComponent("Library/Application Support", isDirectory: true)
                .appendingPathComponent(name, isDirectory: true)
        }
        return support.appendingPathComponent("api-keys.json", isDirectory: false)
    }
}
