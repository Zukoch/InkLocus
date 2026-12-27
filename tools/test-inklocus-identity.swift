import Foundation
@main
struct ProductIdentitySmoke {
    static func main() {
        let home = URL(fileURLWithPath: "/tmp/example", isDirectory: true)
        let ink = ProductIdentity(bundleIdentifier: "com.zukochan.inklocus")
        let old = ProductIdentity(bundleIdentifier: "io.github.groundgrounder.Hortus")
        precondition(ink.name == "InkLocus" && ink.cliName == "inklocus")
        precondition(old.name == "Hortus" && old.cliName == "hortus")
        precondition(ink.secretStoreURL(home: home, environment: ["HORTUS_DATA_DIR": "/tmp/hortus"]).path == "/tmp/example/Library/Application Support/InkLocus/api-keys.json")
        precondition(ink.secretStoreURL(home: home, environment: ["INKLOCUS_DATA_DIR": "/tmp/ink-test"]).path == "/tmp/ink-test/api-keys.json")
        precondition(old.secretStoreURL(home: home, environment: [:]).path == "/tmp/example/Library/Application Support/Hortus/api-keys.json")
        print("PASS: bundle branding, CLI identity and credential-store isolation")
    }
}
